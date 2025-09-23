#!/bin/bash
# Immediate Test Script - Run this now!
echo "🚀 IMMEDIATE DASHBOARD TEST - 2 minutes"

for i in {1..40}; do
    # Test your nginx custom endpoints
    curl -s http://192.168.81.143/ > /dev/null &
    curl -s http://192.168.81.143/causeerror > /dev/null &
    curl -s http://192.168.81.143/missing > /dev/null &
    curl -s http://192.168.81.143/proxyerror > /dev/null &
    curl -s http://192.168.81.143/fake-page-$i > /dev/null &
    
    # Generate pod logs
    kubectl exec test-log-pod -- sh -c "echo 'TEST $i: $(date) - Dashboard test log'" > /dev/null &
    
    echo "⏱️ Test $i/40 completed"
    sleep 3
done

echo "✅ TEST COMPLETED! Check your Grafana dashboards now - you should see:"
echo "   📈 Log rate spikes in the last 2 minutes"
echo "   📊 HTTP status code distribution (200, 404, 500 errors)"
echo "   ⚙️ Kubernetes pod activity increase"
echo "   🔍 Recent log entries from both nginx and pod"