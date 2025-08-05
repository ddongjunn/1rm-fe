import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../providers/analysis_provider.dart';

class OneRmChart extends StatelessWidget {
  final List<OneRmPoint> dataPoints;
  final String? periodLabel;
  
  const OneRmChart({
    super.key,
    required this.dataPoints,
    this.periodLabel,
  });

  @override
  Widget build(BuildContext context) {
    if (dataPoints.isEmpty) {
      return const Center(
        child: Text('데이터가 없습니다'),
      );
    }
    
    // 유효한 데이터 포인트만 필터링
    final validDataPoints = dataPoints.where((point) => 
      point.oneRm.isFinite && !point.oneRm.isNaN).toList();
      
    if (validDataPoints.isEmpty) {
      return const Center(
        child: Text('유효한 데이터가 없습니다'),
      );
    }

    // 데이터 정렬 (날짜순)
    final sortedData = List<OneRmPoint>.from(validDataPoints)
      ..sort((a, b) => a.date.compareTo(b.date));
    
    // 최소/최대 1RM 값 계산
    double minOneRm = 0;
    double maxOneRm = 0;
    
    if (sortedData.isNotEmpty) {
      minOneRm = sortedData.map((p) => p.oneRm).reduce((a, b) => a < b ? a : b);
      maxOneRm = sortedData.map((p) => p.oneRm).reduce((a, b) => a > b ? a : b);
    } else {
      return const Center(
        child: Text('유효한 데이터가 없습니다'),
      );
    }
    
    // 차트 여백 설정
    const double padding = 16.0;
    const double leftPadding = 50.0;
    const double bottomPadding = 40.0;
    
    // 날짜 포맷터
    final dateFormat = DateFormat('MM/dd');
    
    return LayoutBuilder(
      builder: (context, constraints) {
        final chartWidth = constraints.maxWidth - leftPadding - padding;
        final chartHeight = constraints.maxHeight - bottomPadding - padding;
        
        // 1RM 범위 계산 (최소값보다 약간 작게, 최대값보다 약간 크게)
        final oneRmRange = maxOneRm - minOneRm;
        final minY = (minOneRm - oneRmRange * 0.1).clamp(0.0, double.infinity);
        final maxY = maxOneRm + oneRmRange * 0.1;
        
        // 날짜 범위
        final firstDate = sortedData.first.date;
        final lastDate = sortedData.last.date;
        final dateRange = lastDate.difference(firstDate).inDays;
        
        // 데이터 포인트 위치 계산
        final points = <Offset>[];
        for (var i = 0; i < sortedData.length; i++) {
          final point = sortedData[i];
          final daysSinceFirst = point.date.difference(firstDate).inDays;
          
          // 안전하게 나누기 연산 수행
          final safeDateRange = dateRange <= 0 ? 1 : dateRange;
          final x = leftPadding + (daysSinceFirst / safeDateRange) * chartWidth;
          
          // 안전하게 y 좌표 계산
          double y;
          if (maxY <= minY) {
            // 최대값과 최소값이 같으면 중간에 표시
            y = padding + chartHeight / 2;
          } else {
            y = padding + chartHeight - ((point.oneRm - minY) / (maxY - minY)) * chartHeight;
          }
          
          // NaN 검사
          if (x.isNaN || y.isNaN) {
            continue; // NaN인 경우 이 점은 건너뜀
          }
          
          points.add(Offset(x, y));
        }
        
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (periodLabel != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(
                  '기간: $periodLabel',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey[600],
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            Expanded(
              child: CustomPaint(
                painter: _ChartPainter(
                  points: points,
                  dataPoints: sortedData,
                  minY: minY,
                  maxY: maxY,
                  chartWidth: chartWidth,
                  chartHeight: chartHeight,
                  leftPadding: leftPadding,
                  bottomPadding: bottomPadding,
                  padding: padding,
                  dateFormat: dateFormat,
                  themeData: Theme.of(context),
                ),
                size: Size.infinite,
              ),
            ),
          ],
        );
      },
    );
  }
}

class _ChartPainter extends CustomPainter {
  final List<Offset> points;
  final List<OneRmPoint> dataPoints;
  final double minY;
  final double maxY;
  final double chartWidth;
  final double chartHeight;
  final double leftPadding;
  final double bottomPadding;
  final double padding;
  final DateFormat dateFormat;
  final ThemeData themeData;
  
  _ChartPainter({
    required this.points,
    required this.dataPoints,
    required this.minY,
    required this.maxY,
    required this.chartWidth,
    required this.chartHeight,
    required this.leftPadding,
    required this.bottomPadding,
    required this.padding,
    required this.dateFormat,
    required this.themeData,
  });
  
  @override
  void paint(Canvas canvas, Size size) {
    // 축 그리기
    _drawAxes(canvas, size);
    
    // 그리드 그리기
    _drawGrid(canvas, size);
    
    // 선 그리기
    _drawLine(canvas);
    
    // 데이터 포인트 그리기
    _drawPoints(canvas);
    
    // Y축 레이블 그리기
    _drawYLabels(canvas);
    
    // X축 레이블 그리기
    _drawXLabels(canvas, size);
  }
  
  void _drawAxes(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[300]!
      ..strokeWidth = 1.0;
    
    // X축
    canvas.drawLine(
      Offset(leftPadding, padding + chartHeight),
      Offset(leftPadding + chartWidth, padding + chartHeight),
      paint,
    );
    
    // Y축
    canvas.drawLine(
      Offset(leftPadding, padding),
      Offset(leftPadding, padding + chartHeight),
      paint,
    );
  }
  
  void _drawGrid(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey[200]!
      ..strokeWidth = 0.5;
    
    // Y축 그리드 (5개 구간)
    for (var i = 0; i < 5; i++) {
      final y = padding + i * chartHeight / 4;
      canvas.drawLine(
        Offset(leftPadding, y),
        Offset(leftPadding + chartWidth, y),
        paint,
      );
    }
  }
  
  void _drawLine(Canvas canvas) {
    if (points.length < 2) return;
    
    final linePaint = Paint()
      ..color = themeData.colorScheme.primary
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    
    final path = Path();
    
    // 유효한 첫 점 찾기
    int firstValidIndex = -1;
    for (int i = 0; i < points.length; i++) {
      if (!points[i].dx.isNaN && !points[i].dy.isNaN) {
        firstValidIndex = i;
        break;
      }
    }
    
    if (firstValidIndex == -1) return; // 유효한 점이 없음
    
    path.moveTo(points[firstValidIndex].dx, points[firstValidIndex].dy);
    
    for (var i = firstValidIndex + 1; i < points.length; i++) {
      // NaN 체크
      if (points[i].dx.isNaN || points[i].dy.isNaN) {
        continue;
      }
      
      path.lineTo(points[i].dx, points[i].dy);
    }
    
    canvas.drawPath(path, linePaint);
  }
  
  void _drawPoints(Canvas canvas) {
    if (points.isEmpty) return;
    
    final pointPaint = Paint()
      ..color = themeData.colorScheme.primary
      ..strokeWidth = 2.0
      ..style = PaintingStyle.fill;
    
    final outlinePaint = Paint()
      ..color = Colors.white
      ..strokeWidth = 2.0
      ..style = PaintingStyle.stroke;
    
    for (var point in points) {
      // NaN 체크
      if (point.dx.isNaN || point.dy.isNaN) {
        continue;
      }
      
      // 화면 범위 체크
      if (point.dx < 0 || point.dy < 0 || 
          point.dx > chartWidth + leftPadding + padding || 
          point.dy > chartHeight + padding + bottomPadding) {
        continue;
      }
      
      canvas.drawCircle(point, 4.0, outlinePaint);
      canvas.drawCircle(point, 4.0, pointPaint);
    }
  }
  
  void _drawYLabels(Canvas canvas) {
    final textStyle = TextStyle(
      color: Colors.grey[600],
      fontSize: 10,
    );
    
    // Y축 레이블 (5개 구간)
    for (var i = 0; i <= 4; i++) {
      // 안전하게 값 계산
      double value;
      if (maxY <= minY) {
        value = minY;
      } else {
        value = minY + (maxY - minY) * (4 - i) / 4;
      }
      
      // 값 유효성 검사
      if (value.isNaN || !value.isFinite) {
        continue;
      }
      
      final y = padding + i * chartHeight / 4;
      
      // 위치 유효성 검사
      if (y.isNaN || !y.isFinite) {
        continue;
      }
      
      final textSpan = TextSpan(
        text: value.toStringAsFixed(1),
        style: textStyle,
      );
      
      final textPainter = TextPainter(
        text: textSpan,
        textDirection: ui.TextDirection.ltr,
      );
      
      textPainter.layout();
      
      final dx = leftPadding - textPainter.width - 5;
      final dy = y - textPainter.height / 2;
      
      // 최종 위치 유효성 검사
      if (dx.isNaN || dy.isNaN || !dx.isFinite || !dy.isFinite) {
        continue;
      }
      
      textPainter.paint(
        canvas,
        Offset(dx, dy),
      );
    }
  }
  
  void _drawXLabels(Canvas canvas, Size size) {
    if (dataPoints.isEmpty) return;
    
    final textStyle = TextStyle(
      color: Colors.grey[600],
      fontSize: 10,
    );
    
    // 첫 번째와 마지막 날짜 표시
    final firstDate = dataPoints.first.date;
    final lastDate = dataPoints.last.date;
    
    // 첫 번째 날짜 레이블
    _drawDateLabel(
      canvas,
      dateFormat.format(firstDate),
      Offset(leftPadding, padding + chartHeight + 5),
      textStyle,
    );
    
    // 마지막 날짜 레이블
    _drawDateLabel(
      canvas,
      dateFormat.format(lastDate),
      Offset(leftPadding + chartWidth, padding + chartHeight + 5),
      textStyle,
      alignment: TextAlign.right,
    );
    
    // 중간 날짜들 (최대 3개 추가)
    if (dataPoints.length > 2 && points.length > 2) {
      final dateRange = lastDate.difference(firstDate).inDays;
      
      if (dateRange > 7) {
        // 유효한 중간 포인트 찾기
        int middleIndex = dataPoints.length ~/ 2;
        int validPointIndex = -1;
        
        // 유효한 포인트 인덱스 찾기
        for (int i = 0; i < points.length; i++) {
          if (!points[i].dx.isNaN && !points[i].dy.isNaN) {
            if (i >= middleIndex) {
              validPointIndex = i;
              break;
            }
          }
        }
        
        // 유효한 포인트가 없으면 중간 위치 계산
        if (validPointIndex == -1) {
          // 안전하게 중간 위치 계산
          final middleDate = dataPoints[middleIndex].date;
          final daysSinceFirst = middleDate.difference(firstDate).inDays;
          final safeDateRange = lastDate.difference(firstDate).inDays.clamp(1, double.infinity);
          final middleX = leftPadding + (daysSinceFirst / safeDateRange) * chartWidth;
          
          if (!middleX.isNaN) {
            _drawDateLabel(
              canvas,
              dateFormat.format(middleDate),
              Offset(middleX, padding + chartHeight + 5),
              textStyle,
              alignment: TextAlign.center,
            );
          }
        } else {
          // 유효한 포인트가 있으면 해당 포인트 사용
          final middleDate = dataPoints[validPointIndex];
          final middleX = points[validPointIndex].dx;
          
          _drawDateLabel(
            canvas,
            dateFormat.format(middleDate.date),
            Offset(middleX, padding + chartHeight + 5),
            textStyle,
            alignment: TextAlign.center,
          );
        }
      }
    }
  }
  
  void _drawDateLabel(
    Canvas canvas,
    String text,
    Offset position,
    TextStyle textStyle, {
    TextAlign alignment = TextAlign.left,
  }) {
    // 위치 유효성 검사
    if (position.dx.isNaN || position.dy.isNaN) {
      return; // 유효하지 않은 위치는 그리지 않음
    }
    
    final textSpan = TextSpan(
      text: text,
      style: textStyle,
    );
    
    final textPainter = TextPainter(
      text: textSpan,
      textDirection: ui.TextDirection.ltr,
      textAlign: alignment,
    );
    
    textPainter.layout();
    
    double dx = position.dx;
    if (alignment == TextAlign.center) {
      dx -= textPainter.width / 2;
    } else if (alignment == TextAlign.right) {
      dx -= textPainter.width;
    }
    
    // 최종 위치 유효성 검사
    if (dx.isNaN || position.dy.isNaN) {
      return; // 유효하지 않은 위치는 그리지 않음
    }
    
    textPainter.paint(
      canvas,
      Offset(dx, position.dy),
    );
  }
  
  @override
  bool shouldRepaint(_ChartPainter oldDelegate) {
    return oldDelegate.points != points ||
        oldDelegate.minY != minY ||
        oldDelegate.maxY != maxY;
  }
}
