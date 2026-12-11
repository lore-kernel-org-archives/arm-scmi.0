Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011115;
	b=NwfdK2VcX3NEOPbRVEVQQuqxS5/hM/HtIwZLsThbBPaG9PXvkdQU9KWjLYABwXelpDee
	 +2eVRuSqDlc83tY/LYGl9InquxqBIUEey/aVic3r0IM2SoIsm+lS1SOt44rW072aQppy0
	 ICWARGQBklgACz+5dNdLmKmo8Ry8Vw7EDab1weHWNXcPn9b8oCu5x8ebi9IZsbd/njB5h
	 SQKWJWPk1ytXUvwZz1Foiy2woyI+Y49Qs135wzc8RocH1BA/oeM8+t4NzgzVbFl3fZJGU
	 lFZBjAfJhIm3dfNeuDZy3t2uFWj6ElSqMLMuC+yluRVg/XSPkvnNKNuewQxkBNMTs3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011115;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
	b=yVZFWew8BRkXqn9hMHAavOcajTb/GIpRqsyhSNnTAlLRymah+u60eI2TUkK72SSudbDD
	 eN8D2dElLWTD0d5C+KJVp7quffIg9O24RPTitkExeUPo+8m6kGIo9pw5Am0B4fncF3SYg
	 gvXxod49wqQAI5Pb+1kPPNaAdS/EwW2zRaScxlAlm4+j9wfrufpN6V2fMIowYf/1jnnRV
	 tBgMnpSH2MzTn41qGdvZpzkyHCqaPRAA4i6OK7f4qfVn/CIOT5vBxeTYzQQj5Sbmgk/Nc
	 6owWVekTnMuj9rtLv00FJxCx89qSuGUZEwzOIDlAaJoJMo0Y6ODVtAAkyIZW8u6nLKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HuycsI8P;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keVwJ675;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78FEB60A261D
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78FEB60A261D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=HuycsI8P;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=keVwJ675
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGubMn1173489
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=; b=HuycsI8Pf3xBWJxH
	ha+CNtBGs+U8FX7wEqFYpe+AMRWxgqTNBw8HjcqlPw0J5ONpKQ2auhHdpiuVj/0O
	T60p6Mxib1/Rj5bSUTTwLGt8jbzjdFLI7UqkV5k3BaEqrXZJdfZx3e7nIgNSgNqm
	yyVn8vZt8nBb1V3YOEic4/O6KPiZmCAwF6y/4Rf3naRnnl0nHEZGLv/xlyo9vjBw
	4xx9G1QwHIiukn5gLdObcYHkILosXzK9lN0Ss5GggSkDR/tespz4rhiD2mNo5Tfh
	K9xXcVZqWpjGkKtIJtnC2hkq72TgGd1v22TZb+jmKrGMb/vVWfgGzfGpR0668hGT
	ZHgOsA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt92kqb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:45:13 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1373542b3a.1
        for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 09:45:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011112; x=1797615912; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=keVwJ675sdeKi5/25UDr1FzZ+Nt4+UdjLSVfcIEqFPzX7NysHs3y6+vq85f0FJ+PX4
         duco8mON368Uu20SHDwUQ0gczHW/fbq4UJzv5RGT6rYN38r/j8DKYH4lK1ip5MgQdERC
         FnPyhFn0ZMGWLp0Bs2CZRUBoQh/RQLBG9TFNoqIMzptvA46EXZR0l/0pSTI+CnBs0dIk
         /ewtf8q6396WzjGtNQFGpsQRMwTyRslhVTqXQAJ/VSKVqeBi+h0pXxqfJwbCcoh9L//g
         2+9U0Z2uKMAdaRPqNB9sLT7VpdQm0ftwLh1H1Tgq46e5jpHXY0Eav4oFx5CIaqFbaxbw
         qOSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011112; x=1797615912;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Shut1tF73MqongtA7SKUprYaiuBAiVktangeCDd3srY=;
        b=DslfyaTw8OlvgC44lLX98rY3fqb9oxWCG5G7DjzOjxOWUkc46a6Ck9oyL3PxYDgfwk
         pO0z6VQ/jy3nnD1wQMipCmk4uKHp5/bQ1XtR3vdrwDo0j+mvRCj2qAwcc4LdjxMBmRz9
         9aj3nibm51l7cfAWSr0E2H6Gh9Xps09xPqDbkFP4xD2tCKcwUqbAudsWCq3eEV14XPfn
         MsiSToU3937WRSchK6Fn+ZnNCqMeqaDbNEtzyLlE45uFcx7e2POSxSmOpp5lHscRjl4t
         EJqY1qife5Ey00ZkA7qTN0z1WVlKtsx9ATE52Hod/8MpTXpiVkJn8vTQF/3mqvabDXgh
         g6yg==
X-Forwarded-Encrypted: i=1; AL+hErFd2dL14h9mT0dGWU7dm5MRIfJZNo8nByWdx7tDWX1TqiHrPwq6SptGOGmMCSzv6q0BoPtKMvIo7g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEeeDRY5G2d/rqPsyfCsjFuJYXgWz8Ie4lBf6snCDAtorjBMUeo
	kcZYtPGl0/g7ctuBRw1l+1kxvuSTWB7S7Dv3KCoZ7VJl8k4wY6AnQfdSu5tTKdOm7hrBOtl8Dwi
	bOn5MEoRLfBDYsXTMAA/B5HU3sHNMavP9e3cwnX8LnBMUVWPuSHkrWsx321cr7w==
X-Gm-Gg: AZFdTZeei8uFO+roAKdKHDBBmLv+PmossWM9XLIcU50PWBIDBAxLB3loT9ZGaS+gtB+
	+wvQgWdMv/vjdwKeAGjZ6qkGAic44wf4hmH05PqdhPxk/HY+0IClavSqzvfpo4J1cXmcvP/kUef
	m7ENN4b7gqjIGm6GErC/qzlioIPJVkPkB9Nm8e/71yJuAjf2eh4zBsKbK2wF/I/HViWCIIKL/3r
	8BUPkJTQ1w4hdOIzxjDEajcNDCLlkw/ihsfihYlqyz8lEkpGVO1NmQZTCjqJCgZxvh+TS8wX8v9
	qppYZupWa75ICsCpEB7fcFj4qbLCuQ2CC3jB4KAZtLic9rPKUgfmJ0c/zpaNVh6yKNPfpLXjbBw
	S7zDv9d9AOg3QcjLE7M9a3WNSAiT8QXSfkAKVnjuYhLm6FNUs9XSnWSsyTte0S4HTxYvubnJR2Q
	4NKemK+FM=
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456157b3a.6.1797011112149;
        Fri, 11 Dec 2026 09:45:12 -0800 (PST)
X-Received: by 2002:a05:6a00:39a3:b0:8e0:5ce4:8088 with SMTP id d2e1a72fcca58-8e7c469c2a3mr3456118b3a.6.1797011111548;
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.45.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:45:11 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:33 +0530
Subject: [PATCH v4 5/8] spi: qcom-geni: Use geni_se_set_rate() for setting
 source clock frequency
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-5-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3817;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=JpKjngGfYUvqJpPghdrgR9KC884PF1opbL6Kf96wPf0=;
 b=Y2QX4GofCBwXBdDa8US+twDlc5yOgKH+foIv6QDi9F9X60hNqgtROKNoqpw4+y+9u6OAJLKL1
 fjDsDnenriwD4awN7XkQjkmTs3tTVwMvqXL41VwJrbTHJJx2iiXlYER
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX4Uq0o8udhlPW
 iVbWzNyDK5xHfmwiZWW5rd+6FzFuUNPF0BIOCnTqW9ZvOel78mqKhM3x/3SJk4dbfUmO6BohXeh
 h6b8F539L555XS78xq8xGZhupKCIfAA=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1c36a9 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=V8jFpX-JU2fdHFI84kkA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-GUID: AK-GZB28wTII4gIoz3U2U6eaH_xLJHDz
X-Proofpoint-ORIG-GUID: AK-GZB28wTII4gIoz3U2U6eaH_xLJHDz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXxlegqE+0VWzt
 W4Pij0PlaSo89B1CB5N5rEiwgF7hmxVHSR4tHXark2u06naPOJ3fjpX4LcmszbagryDSufziOMh
 yudUcwcpH+LGWZqq+mQrHsrT4J8eTyqXVgrDryO8R+HkklkiHh6ZWts/CYWf5HXoATSx0OW66si
 Tt61skd+c8dQ4Uzyk4oOdGwnCR1bGDxQkuMw/HsmQKYuimAMJgfbr45rPfxgGNYFsgguzt1m795
 /C/qDz608J7tmBqhNfYNR/IOz3Lotxe7+zQmTlu50PeZPERs+cQESQH35Rj+aPIYq4TqomSabO4
 ezaS77rMLoBrhYQepuqNGYzpMJ6YolH2UQXcJWHxiERgVVPwXDV4ji6+x1itUhUKH28a0sGdswF
 8MEOQ9IrrO6JwRry5yicyN71j1H8J4GpUAFsESHZck2EblGfunuXTvOtpU54z2aL98SvVPZHewO
 WX0NVPZezs8nsVMXyzw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

On the SA8255P platform there is no Linux clock handler for the SE
source clock, so the driver has no way to look up the source clock
index and divider needed to fill the GSI CONFIG0 TRE for a requested
transfer frequency. To work around this, firmware instead exposes the
SE HW supported source clock frequencies as OPPs on the perf domain
device.

geni_se_domain_attach() now populates clk_perf_tbl from
the performance-domain OPP table, allowing firmware-managed
platforms to use geni_se_clk_freq_match().

Use geni_se_set_rate() instead of dev_pm_opp_set_rate()
so clock programming is handled centrally by the GENI core,
independent of the underlying clock-control mechanism.

Acked-by: Mark Brown <broonie@kernel.org>
Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/spi/spi-geni-qcom.c | 24 +++++++++++-------------
 1 file changed, 11 insertions(+), 13 deletions(-)

diff --git a/drivers/spi/spi-geni-qcom.c b/drivers/spi/spi-geni-qcom.c
index 6dcaa31b3304..66885cfc6e27 100644
--- a/drivers/spi/spi-geni-qcom.c
+++ b/drivers/spi/spi-geni-qcom.c
@@ -17,7 +17,6 @@
 #include <linux/module.h>
 #include <linux/panic_notifier.h>
 #include <linux/platform_device.h>
-#include <linux/pm_opp.h>
 #include <linux/pm_runtime.h>
 #include <linux/property.h>
 #include <linux/soc/qcom/geni-se.h>
@@ -84,7 +83,6 @@
 
 struct geni_spi_desc {
 	int (*resources_init)(struct geni_se *se);
-	int (*set_rate)(struct geni_se *se, unsigned long clk_freq);
 	int (*power_on)(struct geni_se *se);
 	int (*power_off)(struct geni_se *se);
 };
@@ -154,9 +152,9 @@ static int get_spi_clk_cfg(unsigned int speed_hz,
 
 	dev_dbg(mas->dev, "req %u=>%u sclk %lu, idx %d, div %d\n", speed_hz,
 				actual_hz, sclk_freq, *clk_idx, *clk_div);
-	ret = dev_pm_opp_set_rate(mas->dev, sclk_freq);
+	ret = geni_se_set_rate(&mas->se, sclk_freq);
 	if (ret)
-		dev_err(mas->dev, "dev_pm_opp_set_rate failed %d\n", ret);
+		dev_err(mas->dev, "geni_se_set_rate failed %d\n", ret);
 	else
 		mas->cur_sclk_hz = sclk_freq;
 
@@ -836,7 +834,7 @@ static int setup_se_xfer(struct spi_transfer *xfer,
 	}
 
 	/* Speed and bits per word can be overridden per transfer */
-	ret = mas->dev_data->set_rate(&mas->se, xfer->speed_hz);
+	ret = geni_spi_set_clock_and_bw(&mas->se, xfer->speed_hz);
 	if (ret)
 		return ret;
 
@@ -1234,9 +1232,14 @@ static int spi_geni_runtime_suspend(struct device *dev)
 {
 	struct spi_controller *spi = dev_get_drvdata(dev);
 	struct spi_geni_master *mas = spi_controller_get_devdata(spi);
+	int ret;
+
+	ret = mas->dev_data->power_off ?
+	      mas->dev_data->power_off(&mas->se) : 0;
+	if (ret)
+		return ret;
 
-	return mas->dev_data->power_off ?
-	       mas->dev_data->power_off(&mas->se) : 0;
+	return geni_se_set_rate(&mas->se, 0);
 }
 
 static int spi_geni_runtime_resume(struct device *dev)
@@ -1251,10 +1254,7 @@ static int spi_geni_runtime_resume(struct device *dev)
 			return ret;
 	}
 
-	if (mas->se.has_opp)
-		return dev_pm_opp_set_rate(mas->dev, mas->cur_sclk_hz);
-
-	return 0;
+	return geni_se_set_rate(&mas->se, mas->cur_sclk_hz);
 }
 
 static int spi_geni_suspend(struct device *dev)
@@ -1296,14 +1296,12 @@ static const struct dev_pm_ops spi_geni_pm_ops = {
 
 static const struct geni_spi_desc geni_spi = {
 	.resources_init = geni_se_resources_init,
-	.set_rate = geni_spi_set_clock_and_bw,
 	.power_on = geni_se_resources_activate,
 	.power_off = geni_se_resources_deactivate,
 };
 
 static const struct geni_spi_desc sa8255p_geni_spi = {
 	.resources_init = geni_se_domain_attach,
-	.set_rate = geni_se_set_perf_opp,
 };
 
 static const struct of_device_id spi_geni_dt_match[] = {

-- 
2.34.1

