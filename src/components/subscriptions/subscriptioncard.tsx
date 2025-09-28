// SubscriptionCard component
import React from 'react';
type Props = {
  serviceName: string;
  cost: number;
  currency: string;
  nextPaymentDate: string;
};
const SubscriptionCard: React.FC<Props> = ({ serviceName, cost, currency, nextPaymentDate }) => (
  <div className="subscription-card">
    <h2>{serviceName}</h2>
    <p>{cost} {currency}</p>
    <p>Next payment: {nextPaymentDate}</p>
  </div>
);
export default SubscriptionCard;
