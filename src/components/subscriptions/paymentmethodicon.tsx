// PaymentMethodIcon component
import React from 'react';
type Props = {
  methodType: string;
};
const PaymentMethodIcon: React.FC<Props> = ({ methodType }) => (
  <span className={`icon-${methodType}`}></span>
);
export default PaymentMethodIcon;
