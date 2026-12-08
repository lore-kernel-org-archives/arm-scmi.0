Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796757118;
	b=XvIXhf1NQzG16RfVD1lxoFZNw5qn7/uqPRiAvebwoyMBrnzC/Es01opQQGAFgt0stjnv
	 AyRtEEVRh7Yx3kFAz5j7ADCGxVuPu0lq8UIilJLaZsMCLYFc0IuNVmk+yZMI0zHJCuwdL
	 gUoeZ7uw0igp5Cfs5OBBoCC8PB65nCc+yz4acTCyZEmtAv51n5aHxFcxljJA5zkE5shL5
	 g1RnUMWl3GlHwebB09uSnmTpz+6xYLPCVfA9V8FtgnVXGLxBNFoS8htTG2v6lLtuzwdDe
	 ht5WZYY3twOr7v+332b4u2zUbkocO8v3cUNTVIkKnhYPxV9HCUVp17iA8PJaBxOtcxg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796757118;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
	b=kKod3FZeozVhMhtqVYIGyWME8GIuqljxv6dlL2sKX/DCRNM8dj7omY0tRjEUYiNO6DN0
	 Kmigew8ok0uhSm7gFNuC3K5OZ3Q3ErMIRzwNoS0titX+FSH4mif9LlNB7dwuJC8LJqzby
	 Q2WgtzA8LJEpEqmY5SWuyRhVbGuA3OxGgSXO42jllIAAwxa9kQMf2xcZo0n4bgcfyDjK9
	 eZoenWxAx5XgFYcnx4WOX1Zk+oCm+yjMgAoGowzQ9hYTknCgr6kfb6vMwfjNHYGqPA8Po
	 dyowg0F8Ixk09JLlaPv5ZXHyt3S1QT35GWclZM8Ks/WZL6WpSyPxaaOzjZ8CiZ+xPrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO;
	arc=none smtp.remote-ip=74.125.224.52
Received: from mail-yx1-f52.google.com (mail-yx1-f52.google.com [74.125.224.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21852606A31D
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 19:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 21852606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IaiEScTO
Received: by mail-yx1-f52.google.com with SMTP id 956f58d0204a3-67db763cec7so180044d50.1
        for <arm-scmi@vger.kernel.org>; Tue, 08 Dec 2026 11:11:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796757117; x=1797361917; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=IaiEScTOXL2NopvAtw1UIhpCK/XujD82ujkhr87OKq2uxWinVsv23k5P0deTIiqgUX
         4KSomGuVEbav5veMQJlptebVQbespKXTjJjdWxvxSCuaPrQ4MevVfxMn3p10wyQKT01T
         Y7MlJN4jevJRJIDsRuzyYqXjc9QjKsqSaMEbzzAHY3njRrC+mB5TX6q/u98lMlwLAoaJ
         nESmtjLhul0bsROQQTmD6zvoFV0mSMrSqP1YWOgCSr7FW9KrVJnWw9kK+kfuNPRZKypc
         gZ5OEidjpcm5wXYzC3cAQ11lxVQwn/x36rF4xprdUOMizPeTjxxOgNtFuKI5smno1axb
         XbfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796757117; x=1797361917;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=4kzlg4n6Cf+3QovgnpdTtQTsocLtK62tFaJ3b5vXrIk=;
        b=xwh3qRRoK7Ajv5tBXSteaWdGjeejMtmJoAV9u/KDUeq6zmaatTIgsMvAZKEwoXqskw
         1DZAG+o1/bkrhtDbBXykiLIDcod+Q3uucPErh5OQYnGFaqrX5EbVh+3g2Yzpxmb4LKPL
         j51/Ca5SYo6vbuKaswDS7Tmlfw6uaDpKeskOX2Z85rObnGqdRdsWKduTW93dOCvryaK3
         9cMmW8HkMgvjm9uiTCSBaS02aHrN78IaiS3bbgVlM5YC5FPke2ap8jLdNqU6AKNJF1Oq
         GBcmIsUgmS//t04Zor/15AwJvd3VfCnuDKz18hdoIiD26vQbPLuqh7OtMBkTryL1+wF0
         jZoA==
X-Forwarded-Encrypted: i=1; AL+hErFqVQQtoJ/Y70juKiBqO4yPogyqyAtr9Tb9T0lZWi00IXfoOR5OUKJwlsT8fMhD+mO3viDH87J6Lg==@vger.kernel.org
X-Gm-Message-State: AB4q+uECcNjppTlbQsg6GAGrDaUA4SwNNb8+Rg6xyx6Y5pbS8CdfQ+t1
	BJPhj8v2cHeSz2LD41h4qNbhECbVE5cA8DU3p1tSBzuwMssLVGRFPwXm
X-Gm-Gg: AZFdTZdsoWgOwmV0C8qnlVEKIw6a5LtjwxeH9UvQwt0n5aQuWNLY2QaNxidQrtlhNM1
	nPi3N7+DiWFvKdw4VL/bN9N3EHMweNlFADeGSwSa81PDkrIXIPKdR5GXYBmjskVPnrLEYfS8du9
	unSZKbar9deFQ/zbGlAQxkOVuTbhV+l1U96mmUS1nb17CTkcU7GtepfU+YMer/wZvxy2lOXs17F
	obPyB75XbXrZni4MFIY3L+9kZIbrHTzje6vyLN35ZCEGLi8ANgLpVN+codfDFqFiu2FQ++N9RwI
	XTL+tjpcp/Po3ufZbS33OmFYtbZPCSc7O+ZKUuPK+8XVNIGpVXxC7nKgSMQrEQDjSDTuE9q7MxP
	4rzrmJa/Ty94k9wW9V/Ko3f4Qzg+wMphyV8V2vzOx83T7pKi82SxxDcxE9NHoNY+98fRrT4dm/7
	IpXlhMZVvPXBFsecEL+LsFpgszuxvgXx13KcmUHWpg8TYNmyVBgQaNGHN2Jn2LAdGZdfkWaAxhh
	uZpph3I84WyF25maQvKVSTm7tV+Cy/dY8eljeJgnaSHyCCIeUwA3d1cJoCvavsZNnVrCQbDd5ZR
	iAnT6834qfSO3ftJzen9uMePZ1kIkZVfJa9RtkHNZbdoaSwi0ONxYY3MOdnRTFtcL06C8aqsKwb
	iD4E/y9rCQanpC1mPQsvE8kg49eyr6FXuZJG9br/OBWq2yOhaRQsQ131SetJC
X-Received: by 2002:a05:690e:1509:b0:679:887f:a2af with SMTP id 956f58d0204a3-6802db14520mr11099d50.126.1796757117044;
        Tue, 08 Dec 2026 11:11:57 -0800 (PST)
Received: from zeppelin-x.sky.internal (dhcp-9-244-177-183.gobrightspeed.net. [9.244.177.183])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-6802cadb49esm216439d50.10.2026.12.08.11.11.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 11:11:56 -0800 (PST)
From: Felipe Infante de Castro <felipe.infante.de.castro@gmail.com>
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Sibi Sankar <sibi.sankar@oss.qualcomm.com>,
	Pragnesh Papaniya <pragnesh.papaniya@oss.qualcomm.com>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Viresh Kumar <viresh.kumar@linaro.org>,
	arm-scmi@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	linux-pm@vger.kernel.org
Subject: Re: [BUG] x1e80100: SCMI perf fast-channel level requests closer than ~500 us are lost; CPUs stay at the lowest OPP
Date: Tue,  8 Dec 2026 14:11:52 -0500
Message-ID: <20261208191152.1085756-1-felipe.infante.de.castro@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <axhBw5Dn3V5I5dj3@pluto>
References: <20261208040333.303678-1-felipe.infante.de.castro@gmail.com> <axhBw5Dn3V5I5dj3@pluto>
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

Hi Cristian,

On Tue, Dec 08, 2026, Cristian Marussi wrote:
> Nice analysis ! I have no clue if the FW has such a limitation on the
> FCs minimum update interval (but it is plausible) and my guess is that
> yes you will need most probably a Quirk at least up until this FW version

Thanks for looking at it.

I will send an RFC quirk then. What I have in mind is small: when the
firmware reports no rate limit for the PERF_LEVEL_SET fast channel, set it
to 1000 us in scmi_perf_domain_init_fc(), so that scmi-cpufreq passes it on
as transition_delay_us the way it already does for a reported value. In my
measurements 500 us still lost 1 request in about 1500 samples and 1000 us
none.

> I suppose such a Quirk will be probably be forever even if/when FW guys
> will fix this and start reporting rate_limit_us.

Understood. Since the quirk would only fill in a limit when the firmware
reports none, a fixed firmware that starts reporting one would keep its own
value, so matching "0x20000-" forever should do no harm in that case. A
firmware that fixes the drop without reporting a limit would keep the 1000 us,
which costs some responsiveness and nothing else.

Two things I cannot answer from here, for the Qualcomm folks on Cc:

  - Is there a known minimum interval between fast-channel level writes in
    this CPUCP firmware, and is 1000 us a sensible value for it?

  - Is it specific to X1E80100? I can only measure a Surface Laptop 7, so I
    would limit the match to "qcom,x1e80100" unless you tell me X1P42100 or
    others behave the same.

I will test the patch on this laptop before sending it.

Thanks,
Felipe
