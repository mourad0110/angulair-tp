import { Component, OnInit } from '@angular/core';
import { HttpClient } from '@angular/common/http';

interface DemoData {
  title: string;
  description: string;
}

@Component({
  selector: 'app-demo',
  templateUrl: './demo.component.html',
  styleUrls: ['./demo.component.scss']
})
export class DemoComponent implements OnInit {
  demoData: DemoData | null = null;

  constructor(private http: HttpClient) { }

  ngOnInit(): void {
    this.loadData();
  }

  loadData(): void {
    this.http.get<DemoData>('assets/data.json').subscribe({
      next: (data) => {
        this.demoData = data;
      },
      error: (error) => {
        console.error('Error loading data:', error);
      }
    });
  }
}

