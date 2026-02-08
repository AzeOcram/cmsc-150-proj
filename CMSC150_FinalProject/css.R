app_css <-'

body {
  background-color: #c8e6c9;
    margin: 0;
  padding: 0;
  font-family: "League Spartan";
}

.top-bar {
    width: 100%;
    height: 60px;
    background-color: #13762b;
}

.sub-bar {
    width: 100%;
    height: auto;
    background-color: rgba(255, 255, 255, 0.2);
    display: flex;
    flex-direction: column;
    align-items: center;
    justify-content: center;
    padding: 5px 0;
}

.sub-bar img {
  height: 40px;
  margin-top: 5px;
}

.sub-bar h6 {
  margin: 0;
  color: #13762b;
    font-weight: bold;
}

.main-container {
    display: flex;
    width: 100%;
    height: calc(100vh - 60px - 60px);
}

.text-tab {
  flex: 0 0 40%;
  background-color: rgba(255, 255, 255, 0.2);
  display: flex;
  flex-direction: column;
  justify-content: space-between;
  align-items: center;
  padding: 20px 10px;
}

.text-tab img {
  height: 150px;
  text-align: center;
}

.middle {
  display: flex;
  flex-direction: column;
  align-items: center;
  justify-content: center;
  flex-grow: 1;
}

.text-tab h1 {
  font-size: 80px;
  font-weight: bold;
  color: #2f5b2d;
    margin: 5px 0;
  letter-spacing: 3px;
  text-align: center;
}

.text-tab h5 {
  font-size: 30px;
  color: #0b7024;
    margin: 5px 0;
  text-align: center;
}

.text-tab h6 {
  color: #0b7024;
    font-size: 20px;
  text-align: left;
  margin: 40px;
}

.project-tab {
  flex: 0 0 60%;
  background-color: rgba(112, 178, 129, 0.2);
  padding: 20px;
  border-radius: 20px;
}

.project-header {
  width: 100%;
  background-color: #13762b;
    color: white;
  padding: 8px 15px;
  border-radius: 15px;
  display: flex;
  justify-content: space-between;
  align-items: center;
  margin-bottom: 15px;
}

.project-header h3 {
  margin: 0;
  font-weight: bold;
}

.select-all-btn-header {
  background-color: transparent;
  border: 1px solid white;
  color: white;
  padding: 5px 12px;
  border-radius: 20px;
  cursor: pointer;
  font-size: 14px;
}

.compute-container {
  display: flex;
  flex-direction: column; 
  align-items: center;
  margin-top: 20px;
}

.compute-btn {
  background-color: #13762b;
  color: white;
  font-size: 20px;
  padding: 15px 40px;
  border-radius: 25px;
  border: none;
  cursor: pointer;
}

.results-container {
  display: flex; 
  gap: 20px; 
  padding: 20px;
}

.results-left {
  flex: 0 0 25%;
  background-color: rgba(255,255,255,0.2);
  padding: 15px;
  border-radius: 15px;
  height: 200px;
}

.results-left h4 { 
  margin-top: 0; 
  font-size: 35px;      
  font-weight: bold;    
}

.results-left p, .results-left span, .results-left div {
  font-size: 30px;      
  font-weight: bold;
}

.results-right {
  flex: 1;
  background-color: rgba(255,255,255,0.2);
  padding: 15px;
  border-radius: 15px;
  overflow-x: auto;
  max-height: 400px;
}

.results-right h4 { margin-top:0; }

'