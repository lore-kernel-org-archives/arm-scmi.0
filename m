Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797011090;
	b=GXgsmlZ7j3mYZvzfY/zn+XY9+4Z/eia+qSWa+ES/Zn0OCtTqADb8CBCPYg464AmvVPwr
	 R6IYf1BWPG1pXG2BAARz/sycjxj4kGyXAZRwEBvo9uZU6xd8bFj+crt7pej8V1K0WZMsc
	 LbOnNg5wBI69+wmeVX6jaYOj/Yx/izl2jyDIlvavDFtWvNgPiEC+PIHdBAaJp81p1EXAs
	 2sNoRaqcRJHvz9N9iUKOC/+kujR/YtH1skm9OQGs0RMoFfOwlRDYHreqqxfew+/cc9XxD
	 gUOQx7oa6dV9NoZN9KGrZ45qZaloy8+OmdCOxajNL0y1Exq37dtT9q+QI7ofJPiNHew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797011090;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
	b=IPTKzwmRRunk7g2N1Kb2ZTwQW/sbkuuSlLLyslvYC8E2tgIw8poYMx2wP6fT0rz+LDBp
	 olsxO76LuSYIeOsKivaTBp0rrrinzqDY4PQO8OZ9sXlywywHQndYfmxDp8Eq3gUFOZV78
	 SHCheZhGUeFvMJR6T9eA5+1DPhhcR28+RRXyIf/oIJyOg0VpmOIbfY+606N4+VqqxtxOc
	 IB7FMSBzuC4zS+Smu+KWpGRbD6KvhxR8of1KFLqxhHFtCsAX8jdLarcNfsMHaoTiHk+bD
	 CDus/Jweawnn8AoM3fK5hd+ifTGhbn+T4Hni87py21WhPT67nunSn+6E2iR2+Xjc4ig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76E62606A338
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E62606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DjTiai7i;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PkuPV7PH
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBGuOZr2579310
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=; b=DjTiai7iUGX4414X
	K4Sp98/Q2OBrgrdNPHjVorrlnnjVs/3aq4gcb3jDdyGPxTlIHhABn/gvJWO9eSu+
	1HEz+SIsYjVCYZF7gSPlROCEgNKso1SfMZNItqKxEQNdpDWvdZOIHJgLPS8ipass
	yxx4URXe/qkGo0ZsZD6qWV4KbCHUcRyFhjau6aphTkWqSQfqC1Hl0yEguJSPFa5G
	8Kq0xD8DCVI9Nv6qWqQARPlgJ6sxUnE9UjG7g2K9Ms6424Qng7H53baqlkzbOmzP
	Ke5QkoUgMVYEK2dcaJ5D1qfhuJtPQl9gNwZPvZNChXZiIHyKuL3OmkK1rvuOQxUS
	UE6TcA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukjj71-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 17:44:48 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8b60129a46eso1373042b3a.1
        for <arm-scmi@vger.kernel.org>; Fri, 11 Dec 2026 09:44:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797011087; x=1797615887; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=PkuPV7PHjsCaenhXpr9SKoFZM6pSS7mg2iOgMPdKqunGsO/eLZcc3G3zr+C5pJLx7D
         yeFSvCQfuyVNf43dzyJUUrzX7di1VBMbNxvFL4FuvihOmjNgxC4dmNOziA1MHTUE2Sh/
         q2y4oPbEMz56NMfWJptbKuAbLo82iyOX11CrfH8W2Bfnp1pjo8x5StBB/XO2pp4Ey+f3
         WNphQ9X0gS1w2BfvUN2Q96Kl1ZWsccxFKGxuj+U2SDhkYn5sv4400RKC1y50PUQHBu1i
         qvAlfUwb+d0pxYdjLNh68jl8IEAunHmHrNA8rzwlKv1zy51jYc07a89mGbxKxi9gqTeV
         QBYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797011087; x=1797615887;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8M8FGdzgn8jGMQ3quk4qMXsfUoyMTo2prAhre2ZKIhA=;
        b=mgPJT1/uGNR35e3pHAq5wrGDfnl3nSeldJYnfIWeuZS7RlaEXkoYF7AFckws9OfJOw
         EsICI3+5fnQRksFXloyVS8X87gmPlL5vjC3p5P1bZXLEOy9Pmpam6k8kedbrtwGyBQOk
         w+sAM4EcE33hv1KOkOGpNXRS9GLfDrdKm5eoFlaEFV9cHaSlR6eIQq0oRSWs4Kts4PLo
         wNc46QSMTPLc77k4ODzcB1xDZQ9JTgizUIXK9HkyoM8MhRMyOtFpRE+ulRDpSY2dyKsn
         INVgdAGa+7zMyUz8HmyPp5KNVfQxR7yuCp7TlSxWhQmH0ovImLQlpvwE6qJjdro2kDX4
         Ffrw==
X-Forwarded-Encrypted: i=1; AL+hErECN1Uigf1a75cAINdaWwiwEnlWtkmNAUTEXMPsV7bogfpwm9FcLo4Vjg54sMwkipz2JJimiKlkEQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uHkTy9+O7nUv1WveYe+3F/qLi/yEX3LYcn9WEbPNz9qBjpn5qPi
	uEjfWo2QT5rJS0xVVAC+BKp7L3ZWldpYxLtaYssAm0zsQ3FVgViMriqosJ6hg/tKIYHqC+uzAds
	AGb5o2WhRurFZWcPqF1eXBQ+yK2nwXRdj00kyUvcKts/46KaAOz27w8u86WG3rg==
X-Gm-Gg: AZFdTZfsKSFpQg3mH/B40m/xrlZG6ial84MrcpK1p7pGNYkcSve7JMY8yAP7jzP7iv+
	ha4cmR0UW3nBxNThNy/anPx1TbCM/3Swvoai3utvQsVoFeoU+I5ZVOB8ALTycFkha5VgzZ25C2H
	3p2ItzqOBZEVC+jf4p9LAzPdg0UsHzSvNAQALxmVi5ALOYokOek/Dk/q16CLNfnJ60EeiDv0KGM
	r4ZptTEXJU1SiZVaQHvdhRgnbnR8AaEjOVodrNAc225xXxiJFqt37hqvkSE7c/8MiVR2fs9MKbd
	0P2XVfXUxqKVChZ4nuejohSsKIse1IjErBuzzkhmQ9J0lGYnoCFvMxmhtN3ZNdCbywcuiHRlz25
	XiuGBQFDIuSjiOQiN6Fagh+ze4E5nojw8/naSorm9RHB+N3KDA4ZnmAwuS0Zmhn0YUUC/cP79TJ
	9xDpi0dKg=
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174068b3a.46.1797011087287;
        Fri, 11 Dec 2026 09:44:47 -0800 (PST)
X-Received: by 2002:a05:6a00:9094:b0:8e1:bab1:bb7 with SMTP id d2e1a72fcca58-8e7c94302a8mr3174039b3a.46.1797011086682;
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
Received: from hu-ptalari-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e7f25506c7sm2236549b3a.42.2026.12.11.09.44.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:44:46 -0800 (PST)
From: Praveen Talari <praveen.talari@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 23:14:29 +0530
Subject: [PATCH v4 1/8] soc: qcom: geni-se: Populate clk_perf_tbl with SE
 source clock frequencies from perf OPP table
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
Message-Id: <20261211-derive_clk_perf_tbl_from_perf_domain_opp_table-v4-1-7b44d4c13aec@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797011074; l=3405;
 i=praveen.talari@oss.qualcomm.com; s=20251114; h=from:subject:message-id;
 bh=vuUn4yWEa7e1eRXufXiELEjcwBdJodi5IkVqwMOx9VA=;
 b=kPrFDgEbA0w7ixpLU8pneBbiksgJ9nSDYkTL085XEGyZiVkRQ21pS0+rrfeXCEdwdhFQVmJdO
 bsEbZU7fkPxCnVMH40YcHmtmSmLF/1+DCbaWYjMz1ofR9yKcchRAZfy
X-Developer-Key: i=praveen.talari@oss.qualcomm.com; a=ed25519;
 pk=NGK/88fjyHXgfhIKwag7+uIytOmyOypvZ/hDFaYPEss=
X-Proofpoint-GUID: J4IwhQXUks9NjYaueGmsp4U4wd43DagN
X-Proofpoint-ORIG-GUID: J4IwhQXUks9NjYaueGmsp4U4wd43DagN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfX7inr3geb2I7v
 Q3E+jTCPIxFOy3SP2tYouzsVVYjD/8xnDJlc3KQab5LJVC480pBhIe0P7tavPA0KFpJ19ocV60P
 SNekvaVIc+hY9Th/u4z16TWeMU7XU9JJBlK5cly0ITEwc2io2Y7ySUVO+M9uQoqIQiKtUmQq2QC
 zM5MutPYOicf+rdEsvFZ3u5KAEVFtr52v0bPgikCKpyZYXiq2pi5CIybxKzPrlU/IGDe3ta8hkW
 mjlOnPe8AlQ9RMn7Gv+xQmHwBKWnQzJpFF9vO4mA3Jog2PCljmm0EPtkOjVcxbSrIVAtkoi6Gdi
 Wt+Qbzpm4Au2qw7nbQQutuDJ9F7XLDoCfAfRGkWzB5L+WyZdbqstMSZauuBiGgK/H+cl/WD0C9r
 27o/91fWX5sMYSnlwhvzZjcx5R2aLpWG6ewnPwDw2cJr3O2XdAqKDMPuMdVoQKH2mMO4bmJucni
 9mIuiYZKgRjDZp8E8VQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3MCBTYWx0ZWRfXw1Ngzn03d2SC
 efbYcIrhaW+9LQRzSNAtVPivBhmTSBtEFEHk0oyw8AXSUrG4F5CuUfybktZ3icDWtWPds+rM/9C
 oSvh869A3u1TXa+r4hSy0g7ufUNuGpI=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1c3690 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=CVJBOM8IPza3kUTEG1YA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110070

Currently, on the SA8255P platform, protocol drivers attached via
geni_se_domain_attach() treat each OPP on the perf domain as directly
corresponding to a protocol value such as a baudrate or requested
frequency, and simply request that OPP via
geni_se_set_perf_level()/geni_se_set_perf_opp(). This does not allow
computing a source clock and divider combination for a protocol
requested frequency, unlike the Linux clock managed path which derives
this from se->clk_perf_tbl via geni_se_clk_freq_match(), and then
applies the matched source clock frequency with dev_pm_opp_set_rate().

Change this by treating the OPP table exposed on the perf domain
device as representing the actual SE HW supported source clock
frequencies, the same role clk_perf_tbl plays for the Linux clock
managed path. Populate se->clk_perf_tbl and se->num_clk_levels by
iterating over this OPP table in geni_se_domain_attach(), so that
protocol drivers on the firmware managed (SA8255P) path can also use
geni_se_clk_freq_match() to pick the closest supported source clock
frequency and calculate the required divider, and apply it with
dev_pm_opp_set_rate() the same way as it is done for the Linux clock
managed path, instead of relying on a direct frequency/baudrate-to-
perf-level mapping.

Reviewed-by: Mukesh Kumar Savaliya <mukesh.savaliya@oss.qualcomm.com>
Signed-off-by: Praveen Talari <praveen.talari@oss.qualcomm.com>
---
 drivers/soc/qcom/qcom-geni-se.c | 34 +++++++++++++++++++++++++++++++++-
 1 file changed, 33 insertions(+), 1 deletion(-)

diff --git a/drivers/soc/qcom/qcom-geni-se.c b/drivers/soc/qcom/qcom-geni-se.c
index 6a7bb9807f50..06d4e8e56ecb 100644
--- a/drivers/soc/qcom/qcom-geni-se.c
+++ b/drivers/soc/qcom/qcom-geni-se.c
@@ -1172,7 +1172,8 @@ EXPORT_SYMBOL_GPL(geni_se_set_perf_opp);
  *
  * This function attaches the power domains ("power" and "perf") required
  * in the SCMI auto-VM environment to the GENI Serial Engine device. It
- * initializes se->pd_list with the attached domains.
+ * initializes se->pd_list with the attached domains, and populates
+ * se->clk_perf_tbl from the OPP table of the "perf" domain device.
  *
  * Return: 0 on success, or a negative error code on failure.
  */
@@ -1183,7 +1184,12 @@ int geni_se_domain_attach(struct geni_se *se)
 		.pd_names = (const char*[]) { "power", "perf" },
 		.num_pd_names = 2,
 	};
+	struct device *perf_dev;
+	struct dev_pm_opp *opp;
+	unsigned int level;
+	int num_opps;
 	int ret;
+	int i;
 
 	ret = devm_pm_domain_attach_list(se->dev,
 					 &pd_data, &se->pd_list);
@@ -1192,6 +1198,32 @@ int geni_se_domain_attach(struct geni_se *se)
 	else if (ret < 0)
 		return ret;
 
+	perf_dev = se->pd_list->pd_devs[DOMAIN_IDX_PERF];
+
+	num_opps = dev_pm_opp_get_opp_count(perf_dev);
+	if (num_opps < 0)
+		return num_opps;
+	if (num_opps == 0)
+		return -ENODEV;
+
+	se->clk_perf_tbl = devm_kcalloc(se->dev, num_opps,
+					sizeof(*se->clk_perf_tbl),
+					GFP_KERNEL);
+	if (!se->clk_perf_tbl)
+		return -ENOMEM;
+
+	level = 0;
+	for (i = 0; i < num_opps; i++) {
+		opp = dev_pm_opp_find_level_ceil(perf_dev, &level);
+		if (IS_ERR(opp))
+			return PTR_ERR(opp);
+
+		se->clk_perf_tbl[i] = level;
+		dev_pm_opp_put(opp);
+		level++;
+	}
+	se->num_clk_levels = num_opps;
+
 	return 0;
 }
 EXPORT_SYMBOL_GPL(geni_se_domain_attach);

-- 
2.34.1

