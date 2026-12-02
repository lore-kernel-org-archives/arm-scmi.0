Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183073;
	b=0XhwJ3LP9Z271djaYN1pBYiJiMaIem5lLxJbjf1uj5iajlxGfWLwtwqQ67aLqFx89vhy
	 HkQikYN3QdTF+m8RpKFx18yyQWSw9wBrK3DqFi300fKmJqqgF0nIg7ve3I5CKEcve9Jzq
	 ZUMUuvjnPWQKdwc/cTMM6YNvZhOAJ2n+wkkkT2VgtE40YkFuwHRXLGMGnZG9gq3XLoekd
	 ROku4C0Cmm2Sd9iSJJcVNgaxt7nFchS8SnnWOkG0RyHmuykTWZ2hayWJn58oMoDuqp0+j
	 u4Wf728/iDg9n7/5R/ZCZoFSgAlnHBFmiPyH8O7izwZL2yuqhkaLKzV0UdUVdjgBiUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183073;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
	b=TOfO9pr3tkUD4o8/a3Aky2wXmOdgSaHMcaMlxz5FBktqvmu8MUcHtuKVONyJV3r1UbmY
	 I/osewx7OfYmZ0x8ewCdG1BDySafqK/7MavkXS3otjRUZvJW2wfNQlnCOvoOzRfPu6lm9
	 9chjOeH2zdLWPxZEhmJkdkVGYWbHZdAcg4e7Xkozxx4NzJse7MPyvcOKXiMdRcUVcogeZ
	 1UgvkW73NZSb1KIJCAPDEh62FgbSSiQ50Ssyr/YD0pm1OAOPNgGWfco2LpRdDRyTAjC6F
	 fWPQAHBQqrccQqsVVR1oF+ccdPt7RvZqXofkfB+BKx3UG3tfGGvgPG//xidqXoJQFCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e;
	arc=none smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8546C606A329
	for <arm-scmi@vger.kernel.org>; Wed,  2 Dec 2026 03:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8546C606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RYYlAY0e
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b4cd576f2aso91661127b3.0
        for <arm-scmi@vger.kernel.org>; Tue, 01 Dec 2026 19:44:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796183072; x=1796787872; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=RYYlAY0e0L/Rqnf7ntoA/+/uU8hmDaw5OjKdtpyBrXsNs6bteCNWTOzsfRWJEx9Ly8
         dfbFy8lGUrs951dWtzISN7BxahQ/3kdzqnv7tiSXs30N3NPywWXcv0bpdSOCbx1MFkGF
         onbfWeqUFf5hADvlwqsAl7vnVNKyfcHTUnRc4elyZEm/6pac/0/WCJ2riZb9/YBTz35e
         Md0V32xSqgJ9JI/knvjz0drZ/tpYZ2NXipqZAhMETDGnF2+1i+Vi+wbvI+re4IyELpyP
         zA3xKtnIcPEGzF5GMg8mkRBOIG6hzH0QD+6N+0ex3LAynQXKxKfCQZOPHtHsr4kv7/cB
         ujNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796183072; x=1796787872;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5LStjpRdlsUQZ9fdHHXgSvA78Z770WF0LDZ37+oQGm0=;
        b=Lfp3eWB2kKQTTxN13bD0u6+y2lo1LvWvc10Q/6PN1vCNVTcD/8AjnwWro6JQBVV+YT
         rirrqgc0FQuzg0i5cnhVsQNLoBmLuGyzF4eMZs2Tr6sIBmFtvo07Jcc6+W0/qg9LZN1z
         /sGef69OyFkWVy69thYL1ozi4ft7HXc8yztNDUEBftN36cg6m4aIQDKOWkospZr5x/oR
         dG1l64NCDZtC5/X6WepvU1YfxCNmGbs7+fDzGuA7jnbu0TfIDwVOs0pAT8tiE0YMwy0P
         zYkKllrGMhwC26LkzgIQQZSFpATy9EQH8v7qtpo1AOSypR1cPV3UYAIFvTWziBK6OF2K
         FxPw==
X-Forwarded-Encrypted: i=1; AL+hErG3oZ8uiQLPRZzeX6JL4PnHWTJ/fGzG4tsfSJdhTWDRMd7lngF1FYuupCP4xzBJIaUgGs8E8+50CQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z+kcfQzOj2Y/pLGUbRhbJirLxjRNE+TZ+vPdA95/LlHclKn8L2q
	Rso6ixMmwLv8CVblxyyQoVOv8snQl1XmvU15eBsx868y7EmVO8WfbpXI
X-Gm-Gg: AZFdTZeXdxOGgLFmAaakmMvmQvlJ1PWc0u7EjDixUqJH9CkxixOKV8h2vkVUutKjIgW
	RLLH7XwwOfn42wMdNxG24b/wm2F2QElakjnUlzK4royb0j4E4+7z2DXxkS8nzDPShUVh736fJc4
	aE8/p3hSqXe0Wm34JIJfhX67D+TXIHnwVZ0DPCvIEayA73NRC14VSuUF2fvIBlzlFaLA71sLpkk
	J31+7KTk892UgA61rnMXr375STMoa8ZtfQBCfrr+kGp4pM0cjCVFztybjkVa6wlSRXgo9KYIWsZ
	B6euXe3c7/4x2fOXgZzJ7xaWt63BjLxV2LspiPdsSsUApbct+V0f8VtBTUjmtm6vYLQ2V1C2FEn
	U5WwTKvVJEVtQ+HaRMyqMLXCDVOyVdGhuZTWLbraFTO/lTm1P2yiVt+ddMKD/UGTM466QGg1x31
	oxHbKDqGEZlinKBVpYxAqCKtnln8RbzkRSt63ERwT9D154hovYMHk2EGVlW+Lr0zT93dw5vq6hP
	yqvJIRxIcrce/lEkg9WiABbTO4GRRZytWXjm8UWduQ3oEuC1+wXv0tlIHYPuMXQxxHL3u+UYNpQ
	oelJHKEmfT4W2Fbe3Hfn7AnD2gWAN8kzt8AtD+ICqfxpvjBaL9f9NX+iHIJczcFhjzG6U9DvdYd
	qMrExpRNg8qnMC4oNcK4H013ILYDK8+Wht3AUi9w2WU4wLS2o
X-Received: by 2002:a05:690c:3010:b0:8b4:f787:a170 with SMTP id 00721157ae682-8b52044088dmr187629237b3.13.1796183072545;
        Tue, 01 Dec 2026 19:44:32 -0800 (PST)
Received: from zeppelin-x.sky (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b5202fb08csm149614867b3.24.2026.12.01.19.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 19:44:31 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org,
	cristian.marussi@arm.com,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	sibi.sankar@oss.qualcomm.com,
	myungjoo.ham@samsung.com,
	kyungmin.park@samsung.com,
	cw00.choi@samsung.com,
	digetx@gmail.com,
	thierry.reding@kernel.org,
	jonathanh@nvidia.com,
	andersson@kernel.org,
	konradybcio@kernel.org,
	rajendra.nayak@oss.qualcomm.com,
	pankaj.patil@oss.qualcomm.com,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-pm@vger.kernel.org,
	linux-tegra@vger.kernel.org,
	amir.vajid@oss.qualcomm.com,
	ramakrishna.gottimukkula@oss.qualcomm.com,
	jia.yang@oss.qualcomm.com
Subject: Re: [PATCH RFC 00/10] firmware: arm_scmi: vendors: Qualcomm Generic Vendor Extensions
Date: Tue,  1 Dec 2026 22:42:54 -0500
Message-ID: <20261202034358.38384-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
References: <20260724-rfc_v8_scmi_memlat-v1-0-cb732bcff1f4@oss.qualcomm.com>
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

Hi Pragnesh,

A data point from a Microsoft Surface Laptop 7 15" (X1E-80-100, 64 GB),
on a 7.3.6 kernel that carries this series (SCMI_QCOM_MEMLAT_DEVFREQ=y)
with the stock x1e80100-microsoft-romulus15 device tree.

Without the protocol@80 node under /firmware/scmi the memlat devices do
not exist and memory bandwidth is capped near 50 GB/s. Adding only

	protocol@80 {
		reg = <0x80>;
	};

gives (STREAM-style test, 3 x 2 GiB arrays, huge pages, GB/s):

	threads   read, without   read, with   triad, without   triad, with
	   4          50.5          107.4          41.0            68.8
	   6          48.6          116.5          39.4            72.2
	  12          48.4          112.5          39.1            69.7

One observation that may be useful: without memlat the DDR clock is not
the limit. icc-bwmon already votes the top step under load, and pinning
the DDR through the qcom_aoss debugfs file shows read bandwidth of 17.3,
25.7, 32.3 and 50.4 GB/s at 768, 1555, 2092 and 4224 MHz, the last equal
to the unpinned result. With memlat the "ddr" devfreq device reads
4224 MHz in both cases, while "llcc" goes from 466 to 1066 MHz and
"ddr-qos" from 1 to 100 under load. So on this board the missing part is
LLCC and/or DDR_QOS scaling.

Others have reported, in the Omarchy tracker (omacom/omarchy issue
18254), a reset under GPU load and a black screen on a warm reboot into a
kernel without the node (GMU HFI_H2F_MSG_GX_BW_PERF_VOTE timeouts) on a
Yoga Slim 7x. I have not seen either yet and am now running the node
daily.

Is the node expected to go into the x1e80100 board files with this
series, and is the warm-reboot behaviour known?

Assisted-by: Claude Fable 5.2

Thanks,
Felipe
