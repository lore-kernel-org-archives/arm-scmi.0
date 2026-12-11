Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011108;
	b=jBBSwg51Ds6kA6/XTlgZJUxvX/izbn2C9dWgthnNRhmhroX5Ezzu37Pr0FfK5zeq3Q5w
	 nAcST2FmUvNcTK33uCj2J1eK2jWB5c6d0wtQY4m6K7SdjZJ3rkmvmMN1nLfPAw7Mw5ywL
	 oUpsl93tVtrWrOGDnhR1Pb7ZRAnU1++Bc2e5L7e3VfEb4NF1ixUaDm5RMHGzygpA88voo
	 811kidHxdFp8VZCZ2M/mPprg4xYfocSP0Dqdgm1cODE/fTWWEkU5dZxvvSEC0OMy+erQR
	 yOcGuDyIYx64ucfh+UtSQuIvirhS0BKbObIkz+1kyCXbRWhag2tb0immrWZR1K4mp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011108;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
	b=GTp+fZcpdBGO/tGuu9uDQTY2wTSlN5SD64wdCcTqwF1G8G3K3t/xy+Vw4MgVzxXDgXYs
	 AUDpAalasXeb3Vysa9kFV062B0rfZsSMxLSfwypQeGpBeqtkE5C7DkKBqZLtliH29sv4u
	 I2t8fG/aFteab+xTAhD1avluNkTbwt3l4/gz+oLrLfDjLqjnbQ0p5oB4h6RPbTX9i44hN
	 N3ZIcaa/HlrMSDl+hd+EZ65fl10/aPVN6/GLLrqZECVhKwMbfmm9Li9x1rLar2cbPjDy6
	 qIy9Yo3avegUHP2RByaLvGW6ITGSQzHkkFPzfNr3Nlm6T7lO4I+ZXxGiqTctm7RpkXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="Za0L/TqZ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 692B8606A33E
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 692B8606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Za0L/TqZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PR3x4ruw
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuSQt019208
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=; b=Za0L/TqZw+odzi9h
	Nv2uUr9wBdsejd8TQAxOK5x2WqjUONCgziot8KGHHrmjLLX8L1UCkj53vE2WBPLd
	Ve83y9ZzT7GjhaUTOuEQJGN7o5aE8kMdfkr9WMES0mZBeTddCfO6xZ0poOxL+gna
	QTyQzl2sBlZh0uNTy6Bl8lz19gg7lbXzLwct6E/kInGtkc4cSEKAAs5Vh+p1/iTV
	OZCY4IwPLgtrzkw+YhFvY0a8Zwxx1F131XeZqhv4ARpCcSAVKIxUjva6O82uSfGi
	QbncsKKctrwmZFuYVOaXCVHT6H/DWDkf+qG+NupgaD3K7YAg8VdVVCFFFF4c3BuG
	1LktUA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7rucg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:07 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e0d2faaa4fso812132b3a.2
        for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 09:45:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011106; x=1797615906; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=PR3x4ruw+UNFMI7OfqmHHZHW25+iYOTzsnyhMYK5r+Zmi6nU3O+fbnNYjBkdhnnipH
         7aCgT6ZZo9+Vxz5Y9aforXAsfg+YWG7BOXCL2+Ohn+TncFDQ34ypDhZRrC4M4cgkEDge
         S+qGrSD6n8MsHa8NDupGivABhzHxUxvtlwReSZi0B/ouzm5uIjNe5sDmHG9FlH1bcCh0
         DPeGAghmDFXwfLnnPasLZlQ3oXjxXhIHkV2r4lNxlE4VKeW1HMhyPdfo1Wcd9nT/oLDw
         lne2EwwByU7q5I7ZcLZ0goG6FS0PU/t6mdQ7ub9nBcmo4b7pzmYe314JWLg1EXaLVicY
         do3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011106; x=1797615906;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5dTjGgz63SQnF2+KxsSb8FPbu1zUVc9DLYnYPOFf7kA=;
        b=iNp0Nf9/IvOA5uBAZ76ja/sCcvomzs2nMTfn4aVZPgQSsQVSyLWcCarsgSAbGGVWr8
         qBIo7f0VDN+gOqTVaB/LqAyN7svSG2hDHBtrmcgTi7PiHXRIL1wze5yflicxmlNlroGE
         xlS0NEj6cXmUXfCchd3qAaJ8xEIIoATC0w5X3ZwVh7bCp1inb0Ne6olqdHzc3DyWikSH
         i5i/O5bbqDu7ojcTJPGlJXrhdIDf5Md9YOoPxvYXkKloDPHENd8KSc3g7iGOYUXVfS1t
         6Veq0N3WsQCp5B9Dt/3RRAxXCpE83kkmRjIq5UFoO9begXEq5JF9XWfI7mgzqLgMQR4I
         hMBA==
X-Forwarded-Encrypted: i=1; AL+hErFSGUN39FqYSgqx8LyIY2+3HLTugIbi/hFB6Z6HoLm1NOU2F0lE2Wb5epT5dkYecSy7h02kK5h2GQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uEwTUjUYTvY0XDoBXgm/HLuCF8aBHV4vHps6VKw11hGAK/Olb8A
	mW7/6MKdodh6bNQg4J7bWL6ClcjxzsLNP0b5wWho6r2HSCr3iGxEuv1bgih1FyFzk1ZVjqB5hUR
	8WH5sFSNIa69jmQGyxFitPb2+PQPRCbZSbvpSpjgzHSzc19Dm9B7op41cwk5EJg==
X-Gm-Gg: AZFdTZcSCH2FZvTJR9s3TnyO4AV3CaYduTlSMYII4NN/L2Q8HeEv85iWkLsSyYDFzAv
	CZ34QFGK/BPZHVgxZtVPbW9JfZaRVKuaw0H/9wJvcuEaIB/o1IMRzn2dsqw2exUkQGFmxa9VBjG
	b12ZCiJkPgDKDrA9feu/S6WpUyID39Lyc77TIEbJP/mg4/SN+b6BgEwiLA8AZz6NbPEVoUx7/Qq
	MpTotCzS9CPVA8DjJKF2MB36uTOyffDknmUmyee87uBAafI6t+FQmBZMp9R20TdAy4+cC4k6eIR
	gbt2mEuZxsu3/nhVor1JKRy7/OVn9D7VILyZq8+8yxlLNQiDkzZIFobFTCXgOgP0C8xatIeNcl1
	EqvWiRCYjmMJjwki950XM2a1W01tiQ6U1Ab9XyANKB+jZyIFtlra3oyzRA8drFazKDOXU8pfXt7
	/GhcjIIx8=
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532520b3a.0.1797011106120;
        Fri, 11 Dec 2026 09:45:06 -0800 (PST)
X-Received: by 2002:a05:6a00:8c0f:b0:8e0:8137:5277 with SMTP id d2e1a72fcca58-8e7c1156fd7mr3532483b3a.0.1797011105343;
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:05 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:32 +0530
Subject: [PATCH v4 4/8] serial: qcom-geni: Use geni_se_set_rate() for
 source clock configuration
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-4-7b44d4c13aec@oss.qualcomm.com>
References: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
In-Reply-To: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-0-7b44d4c13aec@oss.qualcomm.com>
To: konrad.dybcio@oss.qualcomm.com, Sudeep Holla <sudeep.holla@kernel.org>,
        Cristian Marussi <cristian.marussi@arm.com>,
        Ulf Hansson <ulfh@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Jiri Slaby <jirislaby@kernel.org>, Mark Brown <broonie@kernel.org>,
        Viken Dadhaniya <viken.dadhaniya@oss.qualcomm.com>,
        Andi Shyti <andi.shyti@kernel.org>
Cc: mukesh.savaliya@oss.qualcomm.com, chandana.chiluveru@oss.qualcomm.com,
        arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-serial@vger.kernel.org,
        linux-spi@vger.kernel.org, linux-i2c@vger.kernel.org,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=4422;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=bkwkKvYTCa+dTX2+R4+Y3Ekt1OpKfigCi9LLYaFDkPk=;
 b=iZYvKcLTuF5knhqhP33RZToe1dJzBPMixqxIoJovEUoRN/hg/jaHL6QR5/HcVMfIyNjM22WqY
 8U/SrBXcRDyB4lsmvIlXwt6ex+WnYjpn5gDP3XawZsRuRCLaRlZ5k46
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX8DIHWmcjPVIj
 VSRjLLn5cZqKR3krehWMQLjfrfbiNgUpMMvp1pAsJ6dHrPEfk76HZ9kH1Y5tAjwkXj0T1IW+/FB
 MQTJMI7ttUkqGn45f4nk13CgJSGXkNo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX165wmSEFhxPA
 d+39WeCAnCOPu8z8goue4EJ675Bm+kx2YmEr6x8PouHn1F4SWc5W8vEneyi9FI9xR1OBep2uSJL
 UkAFyz6e+43Tt5COGT3XsYV1ilYk7jgdvVUZSN0RHDXYT9Jde4bRZCXBr4SK6Q8M8ZpR0s0mwfX
 ba3yecan+rEV8hmgKT1g8NDnzx6s/N3cF0OdoD/W0gZZ3u5c5bADSrD6h+8TkXo2pFZhItq7qOB
 SLoXM2Z6lf6UT7cGYQ2vcmMMGk7RALTxoJ0jrRgwRE4T9DjfCa6wj4HuUS2zHMzrP7Btbo9rxVJ
 3rhSs+Y2XFbtVf5k0+1zTp1/8wtbodCXn90zuXa5JKH5RDqFeHmwV1wD6/QWysIKhoNeUguWd6i
 EYeTuarE2lyO1HCsvgbvTqgpR5kaHc3JE+q6fYnvSeQpPab2hzb8Xt5tfpExJqVPjmucRLooMe/
 hhucC/K4CBi4nx5490A==
X-Proofpoint-GUID: MZKbbBl_N6SPezUiN7md91p7cV1Rv-59
X-Proofpoint-ORIG-GUID: MZKbbBl_N6SPezUiN7md91p7cV1Rv-59
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c36a3 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=_eeGUSGHzPgYkwSUgSAA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110070

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to compute the divider needed
for a requested baud rate. To work around this, firmware instead
exposes the SE HW supported source clock frequencies as OPPs on the
perf domain device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Call geni_serial_set_rate() unconditionally from
qcom_geni_serial_set_termios(), and use geni_se_set_rate() instead of
dev_pm_opp_set_rate() so clock programming is handled centrally by
the GENI core, independent of the underlying clock-control mechanism.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/tty/serial/qcom_geni_serial.c | 26 ++++++++++++++------------
 1 file changed, 14 insertions(+), 12 deletions(-)

diff --git a/drivers/tty/serial/qcom_geni_serial.c b/drivers/tty/serial/qcom_geni_serial.c
index 123d1395c7ce..88b64db0ce06 100644
--- a/drivers/tty/serial/qcom_geni_serial.c
+++ b/drivers/tty/serial/qcom_geni_serial.c
@@ -113,7 +113,6 @@ struct qcom_geni_device_data {
 	bool console;
 	enum geni_se_xfer_mode mode;
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long baud);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -1461,7 +1460,10 @@ static int geni_serial_set_rate(struct geni_se *se, unsigned long baud)
 
 	uport->uartclk = clk_rate;
 	port->clk_rate = clk_rate;
-	dev_pm_opp_set_rate(uport->dev, clk_rate);
+	ret = geni_se_set_rate(&port->se, clk_rate);
+	if (ret)
+		return ret;
+
 	ser_clk_cfg = SER_CLK_EN;
 	ser_clk_cfg |= clk_div << CLK_DIV_SHFT;
 
@@ -1499,7 +1501,7 @@ static void qcom_geni_serial_set_termios(struct uart_port *uport,
 	/* baud rate */
 	baud = uart_get_baud_rate(uport, termios, old, 300, 8000000);
 
-	ret = port->dev_data->set_rate(&port->se, baud);
+	ret = geni_serial_set_rate(&port->se, baud);
 	if (ret)
 		return;
 
@@ -2059,15 +2061,19 @@ static void qcom_geni_serial_remove(struct platform_device *pdev)
 static int __maybe_unused qcom_geni_serial_runtime_suspend(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
+	int ret;
 
-	return port->dev_data->power_off ?
-	       port->dev_data->power_off(&port->se) : 0;
+	ret = port->dev_data->power_off ?
+	      port->dev_data->power_off(&port->se) : 0;
+	if (ret)
+		return ret;
+
+	return geni_se_set_rate(&port->se, 0);
 }
 
 static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 {
 	struct qcom_geni_serial_port *port = dev_get_drvdata(dev);
-	struct uart_port *uport = &port->uport;
 	int ret;
 
 	if (port->dev_data->power_on) {
@@ -2076,8 +2082,8 @@ static int __maybe_unused qcom_geni_serial_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (port->se.has_opp && port->clk_rate)
-		return dev_pm_opp_set_rate(uport->dev, port->clk_rate);
+	if (port->clk_rate)
+		return geni_se_set_rate(&port->se, port->clk_rate);
 
 	return 0;
 }
@@ -2160,7 +2166,6 @@ static const struct qcom_geni_device_data qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2169,7 +2174,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_console_data = {
 	.console = true,
 	.mode = GENI_SE_FIFO,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 #endif
 
@@ -2177,7 +2181,6 @@ static const struct qcom_geni_device_data qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_serial_set_rate,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
@@ -2186,7 +2189,6 @@ static const struct qcom_geni_device_data sa8255p_qcom_geni_uart_data = {
 	.console = false,
 	.mode = GENI_SE_DMA,
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_level,
 };
 
 static const struct dev_pm_ops qcom_geni_serial_pm_ops = {

-- 
2.34.1

