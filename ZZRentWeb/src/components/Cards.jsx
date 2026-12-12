import React from 'react';

export default function Cards(props) {
  return (
    <div className="col-12 col-md-4 d-flex justify-content-center">
      <div className="card car-card w-100" style={{ maxWidth: "18rem" }}>
        <img src={props.vehicles.vehicle_img} className="card-img-top" alt=""/>
        <div className="card-body d-flex flex-column">
          <h5 className="card-title text-center">{props.vehicles.brand}</h5>
          <p className="card-text">{props.vehicles.modell}</p>
          <p className="card-text">{props.vehicles.year}</p>
          <p className="card-text">{props.vehicles.fuel}</p>
          <p className="card-text">{props.vehicles.category}</p>
          <p className="card-text">{props.vehicles.daily_price}</p>
          <a href={props.link} className="btn btn-primary mt-auto">
            {props.linktext}
          </a>
        </div>
      </div>
    </div>
  );
}