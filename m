Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798192279;
	b=vAk1JWPEuihtF+Nbzh7wEp9zWWa3Ld51kk0lHm8Epf7iLozTFFCbS8XRQC5LKLfqwcMs
	 HBwny3+hbpbpOVS6NdCgvw2XG7zD54HgxxNZRp8ucXqOGs7kP8yrKunlbK48By431D/uf
	 l7RKiHQjlGjZVbO55GrMJ6zbHy6CmhEati3w1Ou+7P6JE4WgHq+3CgruzW4HtuSjlk8Nd
	 uz8tW13vz1aFZApt9D3MNHTy5pejcWrPnQ9IGO3Ik7u+/7jM5Nc9wYZzh+qWJ7d5d1eq8
	 7y9e+uHbcj0BuTK2Dk7u7wd4Da8GW+FRetWkYoW2I2hwwCcwLf3cdTLljpS98LDCKWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798192279;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
	b=wpIQFOhREeg1Fg7IAC9iF5w9H1p0jM4nfroNKsNdMleRlAkujHtZvlV5N6Th018F9iNy
	 daC23VUQQFn4QktSk5vYg4vuFJNiQyP1TGpFnSwgboHrKmgDc6M/ziPxdD21nfQRxh3yQ
	 ADiGGUk4nRZjQcP2l/xDC01cZvslTZvPa5WFELcHkpbLgBRcNW1O/8Vv1dY0UzGh81S3j
	 sLi7K5MEkgg6rL9TEIZ+TKiktd40mx7KJuGmncYkjGXG/7xGFjaASSxTDlqjwknEnoHYJ
	 2BDlx5f9LV8mglYdlQguFi+OrXZ/4503adRFO18Q+j5U3WwKR7erYLQOeeeD2i7ZIZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6PFOuts;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fx0hyoAZ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19015606A31F
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19015606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=I6PFOuts;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fx0hyoAZ
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP874qY3715672
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=MHLIjNCecKG
	3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=; b=I6PFOutsAedCnLU5NPTTnNs1EOY
	0vwd0H0geEpCbRednB4InJ4ha6MpwoCYMZnCD0CuD0iZxqosa7uSQdARihs79Zgj
	oQp7OCRP/rAZZXa20oDsQh7hWruURMsWYGwk5biktHeeqGyJvh+3Rg8QkD7CaLYh
	9z5IbF0ntRniMGJNNXJFDYSpxMYldkA1F3Jft/W5O0y1XcWZQwQ7+lPwMP3RaNso
	/+1xxtBXaEcQjy4sfrb7/lvEqJRXc4rrX2fU4M9vRWlX4OPJULNXC1nvIeVf4f9w
	u9UEZxHNb+ZYLlwWg2R6hTLjihSe6hY/u63mthcrBga7fKZCAQNnqJA7w8A==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js26wavhc-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 09:51:16 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b9c4f48b8aso4398350a91.1
        for <arm-scmi@vger.kernel.org>; Fri, 25 Dec 2026 01:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798192276; x=1798797076; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
        b=fx0hyoAZyKAO/tnwykkFImgZbhWzYg4h804ueOIT0zR5V3vjLeJ6Pye/PSNzt5ZADL
         jEUt0exZT9hZOrmaZjjW7C1A99xHSKfPuprGNTnpsDUXVBZlD52285byTSlKTSagLSeW
         bzmKUckgVmJHMlFnAKtCqG3QJ8dCcPCs1ZUYwTGESbnUnM+AYfFrExictNMijzdkyp9U
         OROHTbzC7B0ppmqlOjUOMFyUb4YBPcknBgDK+lwLU1ZfKThtmILQLNxR0VQmMra/bMEj
         oafcyZolht+uTgAiGKRnovM6zrfkstHL/gaRj9LIHCUs4u7uKrp4VeLJ0j61UfcSgppG
         s34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798192276; x=1798797076;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=MHLIjNCecKG3aEf+E1XISd7NmGnOTJJfHuKwFMWNek0=;
        b=KGgDtTkgQ20QnwLAOpRkCSU56xGJbA5IguZhq7UKKFc87C/Xf7L9rjLD7deuCGmXig
         QAwnbGPVKMzErlapwlWVkdTUFpamDhnPePdOXfeUgDiISILT4jlgSMX2D60HWwhiysSl
         rOLBopJag+Zfp0ITu/Yh7EUz0Yd8niWwjMZDBYF8RVxg9mCqUnncKv7wki/c6Z53kcz7
         rn63NhiMW+cGEu4k/M9wGIObVMYoZHdvw76XjzjrwLUvOMF50oxKydRZcnUyxk3j8f64
         ISIteBUDlgNR9kMM5CnKFl5rg5f79Pouf9EQCQdlgmS+1HTj5FysXvAcKzA+GoulRM24
         4JVQ==
X-Forwarded-Encrypted: i=1; AL+hErEF94X+WweSn1Yt+ki8qPx+CdU5xKC6gIGKJmveNOvsqSiS22Wymac9+T0/3saJcacnWI6QkUdY/g==@vger.kernel.org
X-Gm-Message-State: AB4q+uHYqJwwRf3NPk01GNvukL+2xL+UPorfNm9aIggsKnj/eVWMd6a0
	oJOUaebQ9dFxhz5hQbxIBDRbdal8gf8QuzXnVvvOhj9Bdw/VUm8QlbY6AsMw/QO9dcYw554ah+F
	VSqO+t4TfZyT7DmCu2QiNJPp4BppdmNpnV9MDCEZ4InGYYPMFooMskQdMGllTSs+zpByufw==
X-Gm-Gg: AZFdTZfWIwmKx4oqZKFj1W6XHSoO50cxN7gfsZfYRRjImfGG7GAAbkEcujFIIZmvKbK
	hNVSf7to0D34VltWTj4DtKXr44M4rfoPei7ZaFAGirLI3WyCBnB+gqkfUtD7hKU32FOC4yHUWLv
	1ZB2aorpqNuZndUbIH9JlBuzYGT1jEg2C6G9tYAZ6zsh5LCG+OyF3KwLPsACXtvqBjzrhP32p15
	z3XJgqgn8bcyemsCg1Q7vAabHTPCokEt/eEaBdBV6Sa+mRPPuJdmbD+jnPoYV8GzV0tDQ/f3wAH
	41Vyypq3DO2YsFy19CooESfu8YTM/qZnOfykSVsshs8ZQqrArLydcoYCrFonvMLoIYIQj/rnGmo
	Fw5xR4pH1rLg8/pLDMdgfKvIHM0hfkVbXlqBYMdm3OY0f8Xnv8C3rqcvk5vuHeSgC6t4nPYPLx5
	6DsIk=
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr9492174a91.51.1798192275534;
        Fri, 25 Dec 2026 01:51:15 -0800 (PST)
X-Received: by 2002:a17:90b:1c86:b0:3ac:ffb8:183b with SMTP id 98e67ed59e1d1-3bbbb7e08cdmr9492152a91.51.1798192274931;
        Fri, 25 Dec 2026 01:51:14 -0800 (PST)
Received: from le-cd01-lnx.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbcb53e62asm9765953a91.0.2026.12.25.01.51.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:51:14 -0800 (PST)
From: Xin Liu <xin.liu@oss.qualcomm.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
        Sibi Sankar <sibi.sankar@oss.qualcomm.com>
Cc: MyungJoo Ham <myungjoo.ham@samsung.com>,
        Kyungmin Park <kyungmin.park@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, arm-scmi@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH RFC] PM / devfreq: qcom-memlat: Forward the min/max frequency limits to CPUCP
Date: Fri, 25 Dec 2026 17:51:04 +0800
Message-ID: <20261225095104.1698370-1-xin.liu@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-7-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-7-cb732bcff1f4@oss.qualcomm.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: siG289I42JFILOZkCVoR-ahf1DCWrvVt
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX4FK/1ycYirs1
 n4HyYso9A/kOYaQBYTd3MNUmd/kvNCUoyLDlYteGnIheI9KpGpoz/cEc2lzAB9Hnw+zEMY83I2i
 uELdOcP1keAOUBPPWC9k7twyW5bB1DQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzOSBTYWx0ZWRfX+fLhnRZ8P6KM
 xvvbEvNyb0Eti8c/Kf69QOhNhQQC4ZQ5vEWw/ghW2yn+/fhcRz6Std0X2/KcwQmQU3vRh/Fkxl1
 PgkH9dG6L2pM+7H/l1aMorcj2GZ/T+qC8j9sQWBFUDHxQ7ft19z75xKnCNLOxVq/cBJbDfQkr5w
 V9wd6e0AOd1svrVdDt66pnu733OZj7AXUYWpENGhcMJA+aenHcUDrXGyFbxPrDunjzi3vY0l2/5
 u+EucPKlqxYMmF3p07ufOGRgeqjrYXsWCD9KIYVSeSilZqWpN7wPRXSLBZpmv/9TSUrrKsaLjNA
 EWY9CGU8GIroXA0HJ97GtW7TPWALKT+MFrANYvdnZXDR2wjjG2QrIzD/pShyYo+KnEJJh234+sD
 eneQOeRhpgCUi47abeFgFyf/ONqRNlb2RX9fmcKA2j2nJvsdUD1OWs92aZBPPj9bW7vOSymPDnS
 X7jvtnKjuza2/IJcecg==
X-Authority-Analysis: v=2.4 cv=He6B3SE8 c=1 sm=1 tr=0 ts=6b2e3c94 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=EUspDBNiAAAA:8
 a=lIvcCPt06OcV87SJfBAA:9 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-GUID: siG289I42JFILOZkCVoR-ahf1DCWrvVt
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 priorityscore=1501 suspectscore=0 clxscore=1015
 impostorscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250039

The memlat buses use the remote governor, which only tracks the frequency
CPUCP picks. For TRACK_REMOTE governors devfreq_set_target() never calls
into the driver, so a write to /sys/class/devfreq/{ddr,llcc}/min_freq or
max_freq, or any other dev_pm_qos frequency request on the device, is
accepted and never reaches CPUCP. devfreq still clamps the tracked value
to the new limits and reports it in trans_stat, the trace event and the
transition notifiers as if the bus had switched.

On Hamoa (x1e80100), writing the DDR max_freq (4224000000) to min_freq
leaves cur_freq moving between 200 and 547 MHz. The only way left to hold
a DDR floor, e.g. for a latency sensitive workload whose memory accesses
stall behind display scanout while DDR runs low, is to send
MEMLAT_SET_MIN_FREQ by hand through the SCMI raw interface.

Register DEV_PM_QOS_MIN_FREQUENCY and DEV_PM_QOS_MAX_FREQUENCY notifiers
on the bus device once its devfreq device is added. On a change, compute
the effective range the way devfreq_get_freq_range() does, within the
memory_range of the SoC and with the floor never above the ceiling, and
send it to every monitor of the bus with MEMLAT_SET_MIN_FREQ and
MEMLAT_SET_MAX_FREQ, as configure_cpucp_mon() does at probe. The ceiling
is raised before the floor and the floor lowered before the ceiling, so
CPUCP never sees floor > ceiling; limits that did not change are not sent
again. The notifiers are removed, and the work cancelled, in
scmi_qcom_memlat_teardown() before the devfreq device.

DDR_QOS is left alone: it takes a 0/1 level, which the kHz based PM QoS
limits cannot express.

The limits are rounded to OPPs of the bus, the floor up and the ceiling
down, as a ->target() based driver would end up: CPUCP votes the floor as
given, and a frequency outside the OPP table cannot be accounted in
trans_stat, which logs "Couldn't update frequency transition information"
over and over. They are sent from a work item on the unbound workqueue,
as cpufreq does for its QoS limits, so that a burst of changes is
coalesced into fewer updates, the last one with the latest values, the
PM QoS update does not wait for CPUCP and isolated CPUs are left alone.
The work is also queued once the notifiers are registered, for limits
requested before that.

Signed-off-by: Xin Liu <xin.liu@oss.qualcomm.com>
---

Notes:
    On top of v8, patch 07/10. Not meant to be merged on its own: please fold
    it into the next revision if the approach is fine, or tell me how you
    would rather handle user limits on the memlat buses.
    
    Testing
    =======
    
    Hamoa IoT EVK (x1e80100), next-20260723 with v8 01-10, without and with
    this patch and "PM / devfreq: Do not clamp the frequency tracked from a
    remote agent" (sent as a reply to 05/10). cur_freq read 5 times, 200 ms
    apart; load is 8 x "dd if=/dev/zero of=/dev/null bs=32M".
    
                              v8 alone              v8 + both patches
      ddr (200..4224 MHz)
      min_freq 4224 MHz       200/547 MHz,          4224 x5, trans_stat
                              trans_stat *4224      *4224 (20 of 20 reads)
      min_freq 2414 MHz       547/2092 MHz          2736 x5 (next OPP up)
      (between OPPs)
      load, no limit          not run               4224 x5
      max_freq 1555 MHz       2092 x3 (idle)        1555 x5 under load
      min 4224 > max 1555     not run               1555 x5 under load
      "Couldn't update ..."   22 in about 2 s       0
    
      llcc (300..1066 MHz)
      min_freq 1066 MHz       not run               1066 x5, *1066
      min_freq 869.5 MHz      not run               933 x5 (next OPP up)
      (between OPPs)
      load, no limit          not run               1066 x5
      max_freq 600 MHz        not run               600 x5 under load
      min 1066 > max 600      not run               600 x5 under load
      "Couldn't update ..."   not run               0
    
    Writing the same limit again sends nothing; a burst of writes is
    coalesced by the work item into fewer updates, the last one with the
    latest values.
    
    Open question
    =============
    
    With a min_freq that is not an OPP, devfreq itself logs "Couldn't update
    frequency transition information": its own PM QoS notifier runs first
    and clamps the frequency CPUCP reports to the raw user value, which is
    not in freq_table. For a TRACK_REMOTE governor the tracked value is a
    measurement; should devfreq_update_target() leave it unclamped (patches
    05/06), or round the user limits to OPPs? The patch sent as a reply to
    05/10 does the former; the "v8 + both patches" column above has it.

 drivers/devfreq/scmi-qcom-memlat-devfreq.c | 182 +++++++++++++++++++++
 1 file changed, 182 insertions(+)

diff --git a/drivers/devfreq/scmi-qcom-memlat-devfreq.c b/drivers/devfreq/scmi-qcom-memlat-devfreq.c
index 9ca85b2f4c1a..857a1a769cf8 100644
--- a/drivers/devfreq/scmi-qcom-memlat-devfreq.c
+++ b/drivers/devfreq/scmi-qcom-memlat-devfreq.c
@@ -13,9 +13,11 @@
 #include <linux/module.h>
 #include <linux/of.h>
 #include <linux/pm_opp.h>
+#include <linux/pm_qos.h>
 #include <linux/scmi_protocol.h>
 #include <linux/scmi_qcom_protocol.h>
 #include <linux/units.h>
+#include <linux/workqueue.h>
 
 /* CPUCP AMU event indices programmed into the common/group event maps. */
 #define MEMLAT_EV_CPU_CYCLES		0
@@ -234,6 +236,12 @@ struct scmi_qcom_memory_info {
 	struct faux_device *fdev;
 	struct scmi_protocol_handle *ph;
 	const struct qcom_generic_ext_ops *ops;
+	struct notifier_block nb_min;
+	struct notifier_block nb_max;
+	struct work_struct qos_work;
+	u32 qos_min_freq_khz;
+	u32 qos_max_freq_khz;
+	bool qos_notifiers;
 };
 
 struct scmi_qcom_memlat_info {
@@ -1114,6 +1122,173 @@ static int scmi_qcom_devfreq_get_cur_freq(struct device *dev, unsigned long *fre
 	return 0;
 }
 
+static int memlat_set_limit(struct scmi_qcom_memory_info *memory, u32 param_id,
+			    u32 *cur_khz, u32 khz)
+{
+	const struct scmi_qcom_memory_cfg *cfg = memory->cfg;
+	struct scalar_param_msg scalar = {};
+	int ret, i;
+
+	if (*cur_khz == khz)
+		return 0;
+
+	scalar.hw_type = cpu_to_le32(cfg->memory_type);
+	scalar.val = cpu_to_le32(khz);
+	for (i = 0; i < cfg->monitor_cnt; i++) {
+		scalar.mon_idx = cpu_to_le32(i);
+		ret = memory->ops->set_param(memory->ph, &scalar, sizeof(scalar),
+					     MEMLAT_ALGO_STR, param_id);
+		if (ret < 0)
+			return ret;
+	}
+
+	*cur_khz = khz;
+
+	return 0;
+}
+
+/* Round kHz to an OPP of the bus: up for a floor, down for a ceiling */
+static u32 memlat_round_khz(struct device *dev, u32 khz, bool up)
+{
+	unsigned long hz = (unsigned long)khz * HZ_PER_KHZ;
+	struct dev_pm_opp *opp;
+
+	opp = up ? dev_pm_opp_find_freq_ceil(dev, &hz) : dev_pm_opp_find_freq_floor(dev, &hz);
+	if (IS_ERR(opp))
+		return khz;
+	dev_pm_opp_put(opp);
+
+	return hz / HZ_PER_KHZ;
+}
+
+/*
+ * The remote governor only tracks the frequency CPUCP picks, so devfreq never
+ * calls into the driver when the min_freq/max_freq limits of the device change
+ * (sysfs or any other dev_pm_qos request): they were accepted, reported in
+ * trans_stat, and had no effect. Forward the effective limits to CPUCP as the
+ * floor and the ceiling of every monitor of this memory bus, on OPPs of the
+ * bus, as a ->target() based driver would end up.
+ */
+static int memlat_apply_qos(struct scmi_qcom_memory_info *memory)
+{
+	const struct scmi_qcom_memory_range *range = &memory->cfg->memory_range;
+	struct device *dev = &memory->fdev->dev;
+	s32 qos_min, qos_max;
+	u32 min_khz, max_khz;
+	int ret;
+
+	qos_min = dev_pm_qos_read_value(dev, DEV_PM_QOS_MIN_FREQUENCY);
+	qos_max = dev_pm_qos_read_value(dev, DEV_PM_QOS_MAX_FREQUENCY);
+
+	/* As devfreq_get_freq_range(): the floor never goes above the ceiling */
+	max_khz = range->max_freq_khz;
+	if (qos_max != PM_QOS_MAX_FREQUENCY_DEFAULT_VALUE)
+		max_khz = clamp_t(u32, qos_max, range->min_freq_khz, range->max_freq_khz);
+	min_khz = clamp_t(u32, qos_min, range->min_freq_khz, max_khz);
+	max_khz = memlat_round_khz(dev, max_khz, false);
+	min_khz = min_t(u32, memlat_round_khz(dev, min_khz, true), max_khz);
+
+	/* Raise the ceiling first and lower the floor first: floor <= ceiling throughout */
+	if (max_khz > memory->qos_max_freq_khz) {
+		ret = memlat_set_limit(memory, MEMLAT_SET_MAX_FREQ,
+				       &memory->qos_max_freq_khz, max_khz);
+		if (!ret)
+			ret = memlat_set_limit(memory, MEMLAT_SET_MIN_FREQ,
+					       &memory->qos_min_freq_khz, min_khz);
+	} else {
+		ret = memlat_set_limit(memory, MEMLAT_SET_MIN_FREQ,
+				       &memory->qos_min_freq_khz, min_khz);
+		if (!ret)
+			ret = memlat_set_limit(memory, MEMLAT_SET_MAX_FREQ,
+					       &memory->qos_max_freq_khz, max_khz);
+	}
+
+	return ret;
+}
+
+/*
+ * Applied from a work item, as cpufreq does for its QoS limits: a burst of
+ * limit changes is coalesced into fewer updates, the last one with the
+ * latest values, instead of a burst of SCMI messages, and the PM QoS update
+ * does not wait for CPUCP. Queued on the unbound workqueue, so that it stays
+ * off isolated CPUs. A work item never runs concurrently with itself.
+ */
+static void memlat_qos_work(struct work_struct *work)
+{
+	struct scmi_qcom_memory_info *memory =
+		container_of(work, struct scmi_qcom_memory_info, qos_work);
+	int ret;
+
+	ret = memlat_apply_qos(memory);
+	if (ret < 0)
+		dev_err(&memory->fdev->dev, "failed to set the frequency limits on CPUCP: %d\n",
+			ret);
+}
+
+static int memlat_qos_min_notify(struct notifier_block *nb, unsigned long val, void *ptr)
+{
+	queue_work(system_dfl_wq,
+		   &container_of(nb, struct scmi_qcom_memory_info, nb_min)->qos_work);
+
+	return NOTIFY_OK;
+}
+
+static int memlat_qos_max_notify(struct notifier_block *nb, unsigned long val, void *ptr)
+{
+	queue_work(system_dfl_wq,
+		   &container_of(nb, struct scmi_qcom_memory_info, nb_max)->qos_work);
+
+	return NOTIFY_OK;
+}
+
+static int memlat_add_qos_notifiers(struct scmi_qcom_memory_info *memory)
+{
+	const struct scmi_qcom_memory_range *range = &memory->cfg->memory_range;
+	struct device *dev = &memory->fdev->dev;
+	int ret;
+
+	/* DDR_QOS takes a 0/1 level, which the kHz based PM QoS limits cannot express */
+	if (range->max_freq_khz <= 1)
+		return 0;
+
+	/* What configure_cpucp_mon() has set on every monitor */
+	memory->qos_min_freq_khz = range->min_freq_khz;
+	memory->qos_max_freq_khz = range->max_freq_khz;
+	INIT_WORK(&memory->qos_work, memlat_qos_work);
+
+	memory->nb_min.notifier_call = memlat_qos_min_notify;
+	ret = dev_pm_qos_add_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+	if (ret)
+		return ret;
+
+	memory->nb_max.notifier_call = memlat_qos_max_notify;
+	ret = dev_pm_qos_add_notifier(dev, &memory->nb_max, DEV_PM_QOS_MAX_FREQUENCY);
+	if (ret) {
+		dev_pm_qos_remove_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+		return ret;
+	}
+
+	memory->qos_notifiers = true;
+
+	/* Limits requested before the notifiers were registered */
+	queue_work(system_dfl_wq, &memory->qos_work);
+
+	return 0;
+}
+
+static void memlat_remove_qos_notifiers(struct scmi_qcom_memory_info *memory)
+{
+	struct device *dev = &memory->fdev->dev;
+
+	if (!memory->qos_notifiers)
+		return;
+
+	dev_pm_qos_remove_notifier(dev, &memory->nb_max, DEV_PM_QOS_MAX_FREQUENCY);
+	dev_pm_qos_remove_notifier(dev, &memory->nb_min, DEV_PM_QOS_MIN_FREQUENCY);
+	cancel_work_sync(&memory->qos_work);
+	memory->qos_notifiers = false;
+}
+
 static void scmi_qcom_memlat_teardown(struct scmi_qcom_memlat_info *info)
 {
 	for (int i = 0; i < info->memory_cnt; i++) {
@@ -1122,6 +1297,7 @@ static void scmi_qcom_memlat_teardown(struct scmi_qcom_memlat_info *info)
 		if (!memory || !memory->fdev)
 			continue;
 
+		memlat_remove_qos_notifiers(memory);
 		if (memory->devfreq)
 			devfreq_remove_device(memory->devfreq);
 		dev_pm_opp_remove_all_dynamic(&memory->fdev->dev);
@@ -1197,6 +1373,12 @@ static int scmi_qcom_memlat_configure_events(struct scmi_device *sdev,
 			ops->stop_activity(ph, NULL, 0, MEMLAT_ALGO_STR, MEMLAT_STOP_TIMER);
 			return dev_err_probe(&sdev->dev, ret, "failed to add devfreq device\n");
 		}
+
+		ret = memlat_add_qos_notifiers(memory);
+		if (ret) {
+			ops->stop_activity(ph, NULL, 0, MEMLAT_ALGO_STR, MEMLAT_STOP_TIMER);
+			return dev_err_probe(&sdev->dev, ret, "failed to add PM QoS notifiers\n");
+		}
 	}
 
 	return 0;
-- 
2.43.0

