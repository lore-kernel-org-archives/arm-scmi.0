Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795977957;
	b=YUNg1jK/mJz1IYdo8wIcFqrv5c8gQ2ltdogvfFFNXT80Z+SJwsAqLRavLmEaXognzX0v
	 d9OJpyrw++Kl3wMT8huGl37+Rg9HfGkDeoGMYMOV229VOpMotr1hDztrjbvH205fGl5X+
	 rF5aRgl3KfozzqWOkrXJIc2fyZ/CXle0wlgSwdflLErhE0S1Pz/2PODlfveoKq0KF7oR6
	 0ILhaz0mM8vRInFQ9ZzkJBnnBU1NDTKeb4MONeIV3MHDGQI3Aj2mg3miK3mKZeB4cNrjZ
	 cbA/JdKOy5QmSpxr8Kj//luE+F3/3dhN6sOiPeBNznhiF5fiaK1zIsoZ4nOXzTCAelQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795977957;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=jiaW+s6Uly0WzG95DQ7wC1Fw6X2oyiBNqo1JMhfFCrw=;
	b=vysLeMoVYNFVddSKEuoUSVJB55QgQjhB4sPRMohe4Qr0Ke+Qtebu1lDn34kZZstNa8s9
	 q/6JIoVDI2ykFEnpiqrkIV5KKDcahRMM4iMOf1TvY8mkLKPwjPWIKGEF4UpI428MX2XD7
	 Zo5E6sFdep2EIXZmBWM4qE1/sWdHQU92CEoTQ2UNSI90lXzAado+zEHKKxhmvk69DR2m4
	 rXLZCCe+F6CV/1R0zFoSwJu4c68NX8700FZextCxm0SwqmWaqbnRWuQ32YcJgTRwdmXVW
	 8Ul6fyV+OjkMPLpKXSrHZg+iGjZxFg4aRUrChjSf3C4VMfChh1xC6qUKAfUtFDW/npw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RQ1ytMRn;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51711606A31C
	for <arm-scmi@vger.kernel.org>; Sun, 29 Nov 2026 18:45:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51711606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=RQ1ytMRn
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 26C521575;
	Sun, 29 Nov 2026 10:45:46 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 7E7D43F632;
	Sun, 29 Nov 2026 10:45:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1795977949; bh=f01OQeovlhoNfagch6nLAE4PvrcUWFOie97fA6pmFSg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=RQ1ytMRnVcHCDbJ2AHFCrkewqqLPuJC+46vIPGiu0NBRFpQCyke0de9e9/A63fYJf
	 NPvxqV30kId1QsR8AjsJlwdrGjeICMbzh1qCnCs+E287319k6++BGUBGjQHfLZ143L
	 tqnEvPpaY35kG43YE4AgRR40a6944LKkgFdrKGm0=
Date: Sun, 29 Nov 2026 18:45:37 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Jian Hu <jian.hu@amlogic.com>, Chuan Liu <chuan.liu@amlogic.com>,
	Xianwei Zhao <xianwei.zhao@amlogic.com>, Nick Xie <nick@khadas.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org,
	Linux ARM <linux-arm-kernel@lists.infradead.org>,
	linux-amlogic@lists.infradead.org
Subject: Re: [BUG] T7 SCMI firmware: CLOCK_ATTRIBUTES reply is too short for
 the clock protocol version it reports
Message-ID: <awxy0ewB8jpyEOhn@pluto>
References: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>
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
In-Reply-To: <CAJX_Q+21a1UVE1CCXEGQc4-pdgu_fu32ohxspg5h=Sw7zPdKdQ@mail.gmail.com>

On Sun, Nov 29, 2026 at 09:19:03AM +0000, Lucas Tanure wrote:
> Hello,

Hi Lucas,

> 
> I am working on mainline Linux support for the Amlogic T7 (A311D2) on
> the Khadas VIM4. The SCMI server in the T7 firmware sends a reply that
> does not match the SCMI specification. Because of it, linux-next no
> longer boots on these boards, and mainline will not either once that
> change is merged.
> 
> The problem
> -----------
> The firmware reports SCMI clock protocol version 2.0 or later. From
> that version (SCMI v3.1) the CLOCK_ATTRIBUTES reply has a
> clock_enable_latency field at the end, so the payload is 24 bytes:
> attributes (4), name (16), clock_enable_latency (4). The T7 firmware
> sends only 20 bytes, without clock_enable_latency.

this is the typical case in which after tightening the kernel checks we
broke some out-of-spec platform running in the wild.

While we'd like to have the FW fixed (as per your ask) we try NOT to
break existent deployment by using quirks when needed.

I'll post a possible trivial quirk for you to try about this AMLOGiC
issue.

> 
> Linux log, one line per clock (37 clocks), with a debug change that
> only warns:
> 
>   arm-scmi arm-scmi.0.auto: SCMI Protocol v2.0 'AMLOGIC:' Firmware version 0x0

While at it, it would be good if the FW guys could fix also the reported
FW version which is now 0x0 BUT it should identify somehow the installed
FW binary blob...given that all of the SCMI quirk framework is based on
this.

>   arm-scmi arm-scmi.0.auto: Truncated reply - HDR:002C5003
> expected:24  received:20
>   ...
>   arm-scmi arm-scmi.0.auto: Truncated reply - HDR:014C5003
> expected:24  received:20
> 
> (protocol 0x14 = clock, message 0x03 = CLOCK_ATTRIBUTES)
> 
> Effect on Linux
> ---------------
> linux-next now checks the size of every SCMI reply ("firmware: arm_scmi:
> Add centralized detection of truncated replies"). With the T7 firmware
> every SCMI clock fails, so devices that use them do not probe. On the
> VIM4 the SD card and eMMC hosts fail, and the board cannot mount its
> root filesystem. Older kernels accepted the short reply, but they read
> clock_enable_latency from past the end of it, so the value was wrong
> there too.
> 
> Two other replies from the same firmware are also out of spec:
>  - CLOCK_DESCRIBE_RATES: Linux needs a quirk for it
>    (quirk_clock_rates_triplet_out_of_spec).
>  - During SCMI initialisation Linux logs "Malformed reply -
>    real_sz:8 calc_sz:4 (loop_num_ret:1)". I have not checked which
>    command this is.

This is an historical quirk that is enabled on any FW, because was
historically present on most of original FW reference from which many
vendor FW were forked....nothing really to do here...the quirk is active
and working...

> 
> Firmware on my board
> --------------------
>   BL2   : Built 11:37:41, Apr 12 2024, t7 projects/t7 g6adeddf
>   BL2E  : Built 11:23:05, Apr 17 2024, t7 projects/amlogic-dev g31eecf9
>   BL2X  : Built 11:37:21, Apr 25 2024, t7 projects/amlogic-dev g767c913
>   BL31  : v1.3.2(release):2dd964006, Built 16:38:51, Feb 1 2026,
>           t7 amlogic-dev-1.3 g2dd964006
>   BL32  : ATOS-V3.8.0-ec8c40b03, 11 May 2024
>   U-Boot: 2019.01 (Aug 02 2026), Khadas VIMs mainline build
>   SCMI transport: SMC
> 
> This BL31 is the newest one Khadas has published: khadas/u-boot branch
> khadas-vims-v2019.01-mainline, commit a7b06ca0498f ("bl31: bl31_1.3:
> bin: update to version 3539ff675", 6 Mar 2026), which contains Amlogic
> BL31 commit 2dd964006 (16 Jan 2026).
> 
> Questions
> ---------
> 1. Can the SCMI server send the full 24-byte CLOCK_ATTRIBUTES reply
>    (clock_enable_latency may be 0), or report clock protocol version
>    1.0 if version 2.0 is not fully supported?
> 2. Which other SoCs use the same SCMI server code (S4, A4, others)? They
>    may have the same problem.
> 3. Khadas: if Amlogic fixes this, can you release an updated firmware
>    (bootloader) for the VIM4?
> 
> Boards that keep the current firmware will probably still need a
> workaround in Linux, so a firmware fix alone does not solve this. But a
> fixed firmware would help everyone who uses mainline on these boards.
> I have copied Cristian Marussi, who works on the Linux SCMI code and
> wrote the new size check, so that the firmware side and the Linux side
> can be agreed together.


I'll post a possoble quirk for you to test...it will be matching against

	Vendor:AMLOGIC SubVendor:<NULL> FirmVersion:0x0

Feel free to adapt to your needs.

Thanks,
Cristian
