Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797938558;
	b=tjka0arOGvr/+34sH+dmnImTEyJuUwTR2JvQzxD++d9HSuhcAsA66uUR/6cm1czT4l5Z
	 dOyET3N1ryggoVfi1Tdo6dpSroRYOr+/7kpoC8DIcd1icAEJNVZLurFDYZvMagJxYbexE
	 f28DW6U/WpTGKYtQMl1hXFDyJXIzI5xGUAjzmI+3B+HVrfXDFdPFnx/aQNPsPF0V9o5cL
	 wEbR0oGd4mTO95L/VYZIEFMJHbcnvNk/ZXSXy9bL3cBgvX1NZF+SKBKaY5chBzRTZ3Vy6
	 KSFtNJOnfnliR6FeBu9Y+yozNHvLDB6Imh2TDOhcsUFc9evsIAo8Nx4EjtV+Pzkl4YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797938558;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=oipjw50SNWFXXzMq//rafDsVUQzum2WD1yrn94odcTo=;
	b=JpeJlSoJC9oO0kGW16rPfglQXalG384ciFgUCHn7rXViobTopZyMCWw+ibAUe5Y6YK7X
	 Py+qpf6k4ilOPkucV1nTDOyU069nfZEAfhW8435evBIxwtsnfmrDSkD/8IG3ZeAjcEyA7
	 D9cAMaUk4jQvDrq85YoVJnhL41G1GK6zmAwwuTGpArTYeLW1ouU9Set+p9MOxaIrJTbht
	 d6OHn7jSBw4o3FxSkBQAIfogDRd/qCq6DBRt1ChSHGmWIWmnWQujRxRhmA7LzEqKE6lqh
	 UEQUvDOYLUTBo296+19X/Q1JahpzkNx8OjlasUACowLblYAKfc4B5qzSqIqP/E+EZbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S4UHik6a;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6C5A1606A31A;
	Tue, 22 Dec 2026 11:22:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C5A1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=S4UHik6a
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 97B8B152B;
	Tue, 22 Dec 2026 03:22:33 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 6FBD53F85F;
	Tue, 22 Dec 2026 03:22:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797938556; bh=CXu0nmMb2iOektInEKq9oFtnwdob3iHPzvJm9nT4EkU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=S4UHik6agN2ctFbJwJgKsWUp5eJzOTJnoePkyUHY7avO+DciCxQQpHpOTSFRaVzdI
	 9iI8SAaaS7RmKabLv/hG0zNCL2MQYoC31FCphsoA2lp6Janp4Z6tbI6WiLw3OPg7NB
	 O7IQP5M/hi2iEmAGfL5HrpjT/MIMzH+c04dHd6r0=
Date: Tue, 22 Dec 2026 11:22:30 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Guanglei Zhu <zhugl3@xiaopeng.com>
Cc: sudeep.holla@arm.com, cristian.marussi@arm.com,
	arm-scmi@vger.kernel.org, linux-kernel@vger.kernel.org,
	Liu Chao <liuc63@xiaopeng.com>, guozh23@xiaopeng.com
Subject: Re: [PATCH v2] firmware: arm_scmi: check the number of update
 intervals of a sensor
Message-ID: <aypddl8uapsU5Jze@pluto>
References: <20261211101642.1859582-1-zhugl3@xiaopeng.com>
 <20261222023735.299321-1-zhugl3@xiaopeng.com>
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
In-Reply-To: <20261222023735.299321-1-zhugl3@xiaopeng.com>

On Tue, Dec 22, 2026 at 10:37:35AM +0800, Guanglei Zhu wrote:
> From: Liu Chao <liuc63@xiaopeng.com>
> 
> The reply to the update intervals request carries a count of the
> intervals it holds, and the driver walks that many entries of the reply
> to fill the interval array of the sensor.  The count is taken from the
> reply itself and is only limited by the number of intervals the sensor
> announced, not by the length of the reply, so a reply with a count larger
> than its payload makes the driver read past the data that came back.
> 

Hi,

> Reject replies whose interval count does not fit into their payload.
> 
> Signed-off-by: Liu Chao <liuc63@xiaopeng.com>
> Signed-off-by: Guanglei Zhu <zhugl3@xiaopeng.com>
> ---
>  drivers/firmware/arm/scmi/sensors.c | 11 +++++++++++
>  1 file changed, 11 insertions(+)
> 
> v2: check that the reply holds the count before reading it, and express
> the second check as a plain comparison of the reply length with the room
> the intervals need (Cristian).  Rebased onto drivers/firmware/arm/scmi/.
> 
> Compiled in an arm64 allmodconfig build, zero warnings.  Exercised
> with a userspace ASan replica of iter_intervals_update_state() and of the
> iterator loop in __scmi_iterator_run(), with the bytes past rx_len poisoned:
> a reply whose count names five intervals while rx_len holds three, and a
> reply with rx_len of zero, both read past the payload on the current code
> and are rejected here; a reply that fits exactly, a two-part reply and a
> segmented triplet are still accepted.  Requires an SCMI platform firmware
> behind a mailbox transport; not exercised at runtime.
> 
> diff --git a/drivers/firmware/arm/scmi/sensors.c b/drivers/firmware/arm/scmi/sensors.c
> index 8cc78393c..3e3b07cf8 100644
> --- a/drivers/firmware/arm/scmi/sensors.c
> +++ b/drivers/firmware/arm/scmi/sensors.c
> @@ -295,10 +295,21 @@ static int iter_intervals_update_state(struct scmi_iterator_state *st,
>  	struct device *dev = ((struct scmi_sens_ipriv *)p)->dev;
>  	const struct scmi_msg_resp_sensor_list_update_intervals *r = response;
>  
> +	/* The count below is used to walk the reply, so it has to fit */
> +	if (st->rx_len < sizeof(*r))
> +		return -EINVAL;
> +

You can drop this part of the patch since this check is now in the core SCMI
stack and tagged with Fixes, so this is definitely redundant
(I missed that last time I reviewed this sorry)

	b1c9f9dc3527 firmware: arm: scmi: Harden iterators state parsing


>  	flags = le32_to_cpu(r->num_intervals_flags);
>  	st->num_returned = NUM_INTERVALS_RETURNED(flags);
>  	st->num_remaining = NUM_INTERVALS_REMAINING(flags);
>  
> +	if (st->rx_len < (sizeof(*r) +
> +			  sizeof(r->intervals[0]) * st->num_returned)) {
> +		dev_err(dev, "Sensor ID:%d advertises too many intervals\n",
> +			s->id);
> +		return -EINVAL;
> +	}
> +

This LGTM, but Sashiko still reports a v alid issue:

	https://sashiko.dev/#/patchset/20261222023735.299321-1-zhugl3%40xiaopeng.com

Thanks,
Cristian
