Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593331;
	b=5f1srBk/OGtmuglHwkSyg/u2PNN2vfS7rV7Ada/bPJ0BYudXSlnGUaKaO0+36/eiLylh
	 ewyrS7goP2u0GQKdNkje8e9whjdMJwTMWNAxnSFWqY1vATlANLL3aqEDeZ2AZZi8Hbub/
	 eRxIGN4HIRXfnMsRqRebxY3jDIM5ro1Otd+G568MZTg31t5rTTzjDLLMyDPRfZMVMKzwA
	 /IXZToON8IWt8ceoDXVV4NmDhDEteEWKZDD3DutopcwRT4dLVjmoLGfhr7kBUpb8UDQRa
	 d9GSuxq3zPvCOgjuK4OdhBMw2rn02aKT3wABYpMolf1tTAIN3ZKhQLV4EdzpPGTruKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593331;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=EZjuXza/GbYUnZtLe7Nk0zrRSMmxWdRcaLSCiav5AME=;
	b=aLmjvZN7/osyFh/LpTRNltOMOgzqwJfuurzmhcHLMffg7J2tzOrrNszBAIY0P6pj/+XK
	 13B9H2re1Z8u0eXnxifyAV5dndcuZ1Y0sNiuhjCgHnxycaDMnGQubiHCV22TCPLd2B6HK
	 A+GjjXPUG+14IodC+215MpXoiNLyIdzanUetkqv7+blPHbu5SrRv38KTslYSIX7C0zdw0
	 TZY6D+hI224PhtFxO+isr9wlhr70sB4RAPtFk733snzMIE5GGaFzT8slR6PrH9Bigdx5M
	 k2PqTAHdXQjpH/TjWiqWo4Dq5NYkcSb6dvWvcxMZUNOZ8zJtQbx5UQFG5YTxFmhaAtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N81mHxbQ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 52989606A32D;
	Fri, 18 Dec 2026 11:28:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52989606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=N81mHxbQ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F1000143D;
	Fri, 18 Dec 2026 03:28:40 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 43A1C3F632;
	Fri, 18 Dec 2026 03:28:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797593323; bh=RocN15QCzx66f9wPpZJJEXoR7/r1a3J2QWH96Lngclc=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=N81mHxbQdQJ4bmnKYRZ0/9zX0PPaU8STw47FcYDcFNRUA5iyAPZyn2mNpMol6Z27y
	 7YuLKYzGktLcCCrraiGP8GYzBxjgkytlWOlysK+puo26GAMn/wXaBGp97QxxBZoGUX
	 oWLUVi/QZE6+gUvz8E8FI9NZANAXuC6CDkX0A0pM=
Date: Fri, 18 Dec 2026 11:28:35 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Sasha Levin <sashal@kernel.org>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>, Lucas Tanure <tanure@linux.com>,
	arm-scmi@vger.kernel.org, linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] linux-next: SCMI clocks missing on RK3576 and
 RK3568 since next-20261126
Message-ID: <ayUY49nfszyvFZlX@pluto>
References: <20261213173925.1577264-1-sashal@kernel.org>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261213173925.1577264-1-sashal@kernel.org>

On Sun, Dec 13, 2026 at 12:39:25PM -0500, Sasha Levin wrote:
> Hi Cristian, Sudeep,

Hi Sasha,

just spotted this mail of yours now somehow...

> 
> Since next-20261126 cpufreq does not register on two of the Rockchip
> boards in KernelCI, rk3576-rock-4d (BL31 v2.12.0) and rk3568-rock3a:
> 
>   cpufreq: cpufreq_policy_online: ->get() failed
>   [once per CPU]
>   cpufreq-dt cpufreq-dt: failed register driver: -19
> 
> On the rk3568 panfrost also reports "clock rate = 0" for its SCMI clock,
> it was 594000000. next-20261125 and mainline are fine on both boards,
> and so is rk3588-rock-5b, which runs BL31 v2.15.0.
> 
> This looks like the Amlogic report [1] again. TF-A's drivers/scmi-msg
> reports clock protocol 2.0 up to v2.13, but its CLOCK_ATTRIBUTES reply
> has no clock_enable_latency:
> 
>   #define SCMI_PROTOCOL_VERSION_CLOCK	0x20000U
> 
>   struct scmi_clock_attributes_p2a {
>   	int32_t status;
>   	uint32_t attributes;
>   	char clock_name[SCMI_CLOCK_NAME_LENGTH_MAX];
>   };
> 
> v2.14 reports 3.0 and has the field. With 5b07c36129e7 ("firmware: arm:
> scmi: Add centralized detection of truncated replies") a 20 byte reply
> to the 24 byte request is an error, so CLOCK_ATTRIBUTES fails for every
> clock, clk-scmi registers none of them and the consumers get a NULL clk.
> 37032253839a ("firmware: arm: scmi: quirk: Allow CLOCK_ATTRIBUTES with
> missing latency") only matches "AMLOGIC", and the vendor here is:
> 
>   arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'rockchip:' Firmware version 0x0

Yes that was the fear a bunch of vendors using a buggy and unversioned
FW (0x0) notr only AMLOGIC...

> 
> I don't have the boards, so I have not seen the "Truncated reply" line
> itself, and I can't tell what the rk3568 firmware is built from. This is
> from the KernelCI logs and the TF-A source.
> 
> Without cpufreq the rock-4d takes 23 seconds instead of 7 from /init to
> the first module probes.

I may have some rockchip to try, I'll give it a try next days...

> 
> As this is the upstream scmi-msg code, other firmware built on TF-A
> v2.13 or older should reply the same way, whatever vendor string it has.
> 

The problem in all of this is that the FW is NOT versioned in a way that
is visible to the SCMI stack, so we can only apply Quirks by Vendor string...
...or just use a catch all NULL vendor string for anybody, that would mean,
though that the quirk itself is meaningless and we allow any current and
future FW to just be out of spec...(unless we consider now 0x0 the buggy
version for these vendors and believe future FW release will fix the bug and
the versioning...based on experience I am not so much of a believer regarding
FW matters :P)

> next-20261211, rk3576-rock-4d:
> https://files.kernelci.org/baseline-nfs-arm64-6b1c66d61849c4b872ff69a2/log.txt.gz
> mainline, rk3576-rock-4d:
> https://files.kernelci.org/baseline-nfs-arm64-6b1e1c961849c4b8720b1282/log.txt.gz
> next-20261211, rk3568-rock3a:
> https://files.kernelci.org/baseline-arm64-pengutronix-6b1c67381849c4b872ff6c6f/log.txt.gz
> next-20261211, rk3588-rock-5b:
> https://files.kernelci.org/baseline-nfs-arm64-6b1c66d71849c4b872ff69a5/log.txt.gz
> 
> [1] https://lore.kernel.org/arm-scmi/CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com/
> 

Thanks for the report,
Cristian
