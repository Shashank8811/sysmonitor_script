#!/usr/bin/env bash

# A simple system monitoring script that displays CPU and memory usage and processes.

echo "Welcome to System Monitor!"
echo "--------------------------------"
echo "The CPU usage is: $(uptime)"
echo "--------------------------------"
echo "Memory usage: $(df)"
echo "--------------------------------"
echo "The processes running are: $(ps)"
echo "--------------------------------"
echo "Thank you for using System Monitor!"
