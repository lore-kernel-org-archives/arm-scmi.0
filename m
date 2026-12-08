Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796730719;
	b=x+2WpKr6Q0HB1p87NlPOEu6hZtXNNAw87JkKgol+P2KJoAT5zJ7koDSWzeyS1+moS9M3
	 AIiq0ABKbsztvLEnlZ+bTpx/1NC6+fRWmtmXMVj/wrdlWBkgYHf2zlMEBpHjpt2aJsx9J
	 0ump2pqA0IhgK5wPB/5+CLkShzIwFRUv5H8xWQMJiwyNhfDMOTG8/l9fx4wdpoA7cX6Xg
	 Ds5Pdxbm8xluSSrvUFOCAhmgntPJYR53tMzUY4L3mJGfE8dSV7NLLD/gqgpbuy0r/9nYp
	 0+Xp1MZNPb+QfT0mvHucvm7Gt6Afjh7uwTnDSWfBDJb2Irs4LWuORUNErSZEumwp0ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796730719;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=tS1CFGaq7SakJFqF5Qy+ul1IREmKCuSz0M8ImuuAuR8=;
	b=Y9Bu/vBQTVmHn8q35Pol6fdjXgVkaU4twy4rX5F2IadchsC7z+BWr2JxMzTlGwWuMwf9
	 zI1w1Tsfe4+fcpLdEqtwJ0Q00M9qL63DnNL/XbdJJw+ohX7qLqHIg2mh+7ZjuarvSmpFD
	 hq3qzQYn6pNU7rOGRh7dOtH9D5JOkb9yahPuAnB9NWuSLaAYAkZEDcU10K9W+oXG6umQh
	 kFPQFVA8e+6nryw4QepN80fv8QED193XmdWFRj0cKtAKXP31JjpaT/Zu04SxZhqCuFbti
	 BUwega+IUWa9oZN9Vj16C5DaYKzz8CmVkxJwh67IGBW603EoZUBJfmuWi5yQTJvlszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NfBzsfPt;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4A459606A31D
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 11:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A459606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=NfBzsfPt
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 84CFD1476;
	Tue,  8 Dec 2026 03:51:55 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CA54E3F86F;
	Tue,  8 Dec 2026 03:51:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796730718; bh=+fXIjYEwz+wTpxfCfJjZ53kIMgkd4YoiMuQ7SM1FzVk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=NfBzsfPtRpJF+M+ye9ZkWb9dG9Kxf7XoYCPYwqf1+HVoc7nSySH0fR2TiMKRXnQt6
	 +L3R5P57ljstmTJitAGNNqpeBabrnJa1UZ2gLzcvsyPjOCSoQH1HU2rZg6iK4VxHUc
	 oiduF03SOe2V3Y4wCnUpu3WjU6WdBZuP22Ej45vc=
Date: Tue, 8 Dec 2026 11:51:49 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Nicolas Belin <nbelin@baylibre.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	Jonathan Cameron <jic23@kernel.org>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, clegoffic@baylibre.com
Subject: Re: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free
 at setup
Message-ID: <axfvVUdsGCdCSnA-@pluto>
References: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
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
In-Reply-To: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>

On Tue, Dec 08, 2026 at 11:42:06AM +0100, Nicolas Belin wrote:
> The platform only writes to a free P2A (platform to agent) channel, and
> the agent frees it after reading each message. Nothing sets a channel's
> initial state, so it can start busy, for instance when its memory is
> left uninitialised. Such a channel is never freed, so every message
> sent on it is dropped.

Hi Nicolas,

Correct, but the SCMI Platform server, which would have been up an running
before the Linux Agent, and which DOES own the P2A channel initially, should
have initialized that bits to zero right ? since the platform is definitely
the initial P2A owner at the end of boot.

Moreover the P2A channel is unidirectional so the channel busy bit could
only have been set previously by the platform, thing that is not possible
if the platform has just boooted, so it SHOULD be safe for the platform to
just zero initialize that bit on start...

Having said that, this is clearly the best way for the Agent to setup
things properly workarounding FW BUGS...

BUT...

... what if there was really an initial Notification sent by the
platform BEFORE the Linux Agent booted and that notification is now
pending in the P2A buffers ?

This patch solves the issue on a non-INITIALIZED channel with spurious
bits BUT kills any early pending notification delivery, or am I missing
something ?

> The agent owns the P2A channel while it is busy, so free it at setup,
> before its mailbox is requested.
> 
> Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
> Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
> ---
>  drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
>  1 file changed, 3 insertions(+)
> 
> diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
> index b12bd07c2867..2c2c904236e0 100644
> --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> +++ b/drivers/firmware/arm/scmi/transports/mailbox.c
> @@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
>  		return ret;
>  	}
>  
> +	if (!tx)
> +		core->shmem->clear_channel(smbox->shmem);
> +

Indeed, here you are clearing that bit even BEFORE requesting the channel
so before any possible P2A Notification related IRQ is served (in the hyp it
was a real pending Notification)...

...but in turn this opens a can of worms I think because the SCMI core
initializes all the available channels BEFORE allocating the pool of free
xfers...so any such early pending notification would be lost anyway O_o
(in that case a clear channel is issued from the core before bailing out)

And having a look at that logic, it seems apparrent that indeed the
channels needs to be created BEFORE scmi_xfer_info_init() is called to
allocate xfers (like it is now) BUT at the same time those channels
should NOT be activated until after xfers are allocated...logic that is
currently not existent...

So, on one side your patch kills a possible early pending notification
while trying to fix a FW BUG where the platform did not properly clear
those bits, while on the other side we would fail to process such first
early initialization anyway. (but clearing the channel)

Am I overthinking ? :P

Last but not least, this patch workarounds the problem at the transport
layer in the mailbox transport driver, while this bug would affect any
SHMEM based transport, so if we decide to proceed on this path and have
the agent clearing those bits at channel setup time while ignoring any
possible killing of real early notifs, I'd say that would be better to
for this clear-ops to be done at least somewhere in the core, after
channels_setup is performed for all transport, by using scmi_clear_channel()

...and I would also throw a nice FW_BUG printout whenever that bit is
found set on agent initialization before clearing it...

Thanks,
Cristian
