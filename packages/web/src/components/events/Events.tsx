import React from 'react';

import './Events.css';

export type Event = {
  name: string;
  args: any[];
}

type Props = {
  events: Event[];
};

const Events: React.FC<Props> = ({ events }: Props) => {
  return (
    <div className='events'>
      <h4>Events</h4>
      {events.map((evt, index) => (
        <div key={index} className='event'>
          <div className="event-name">{evt.name}</div>
          <div className="event-args">Args: {JSON.stringify(evt.args, null, 2)}</div>
        </div>
      ))}
    </div>
  );
};

export default Events;