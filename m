Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936581;
	b=KijnYIBLPBX2c9xNDHp4RmKSPRvzOyrVV1pJ4t8/zZFnUafDlBY5N3xAd6Rb0+3YI0hq
	 19frqrlAqvfJ0S8DRMPe7jQ/R6UIMSaiR7PDGPmArP4zCIhSoMWQsR9rSk4PVmB8gkQf6
	 FUViHaBxnuYaEs5Lm0pQqeCS93eDgJNe9VE8IRCr968GiFsIhN7r1jF6Ey/HidzrBACbP
	 XPFwH0G5j50g9jnwV/APzOdDBzCIcEfvNztOe+KQ03kgYPKsgY208YLz68D9wOSo0KfUB
	 U16WA0t9el1vmRv23tcl3U8jPX1yLGDY/CbdISNnNnTEvtIahTegOIdtSXd1dIxrw7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936581;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=zqarjqD8PQbjMxBoG9/0tsuRMdKv2DaWf4Cye/JTZx0=;
	b=ax+CQ2n/1epwaDMx7vvxCZdc4tOMSx7YlE3zuzWZlASoAZR7Yc4iOj00/dzwcOa0bRzJ
	 RKeUhtplzyUW6AmPPrKyjM0blVQkNEU3qWL8LrGbwTtbcJ2LL64RGf6QzFxAIp+Jr0XRX
	 OH4RfMKZshq7giywOMtRmedSxxZeCAajBx/9qQRX6p/yHyMoWEv6aQmb6iPvyXikPIdMr
	 em5m3M04Fw/gmmgR0aLPFdDW40uJowpb1jXiBZrR8i/CP0tzF7RUjbX5hFXUV49hbF5Kl
	 VLYCh/LhFayTEqsraNj3XiU/G+kQUrjrbAbuGOeO8K6pXFqgHwpfsdjLTMs1odSH8HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nnlGE399;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D4230606A31A;
	Tue, 22 Dec 2026 10:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4230606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=nnlGE399
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48B39152B;
	Tue, 22 Dec 2026 02:49:37 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C611B3F628;
	Tue, 22 Dec 2026 02:49:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797936579; bh=HKuHtm2jjAvoJ4iUG4wd8xH3qwL1/dfn5qx49DPvj/Q=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=nnlGE399kotdt7clcKtyyL9N7Td7iOk23c1Rr7/TwebBawdmE8UgeeXRmxfvIOPsp
	 b0gQmAaRkaENMf9nN3d78GWqI8PQ1wU1ALGvdxrBzPWOHDN8wMRpQrKP6/s9MJW8Dp
	 xDb4acLnubEgZYGx043n8ZOffCWVU9w4a02SqWXM=
Date: Tue, 22 Dec 2026 10:49:29 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Lucas Tanure <tanure@linux.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>,
	Cristian Marussi <cristian.marussi@arm.com>,
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-amlogic@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] firmware: arm: scmi: quirk: Read all clock rates on
 Amlogic
Message-ID: <aypVudtw1TiCJU6K@pluto>
References: <20261221215848.1182615-1-tanure@linux.com>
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
In-Reply-To: <20261221215848.1182615-1-tanure@linux.com>

On Mon, Dec 21, 2026 at 09:58:48PM +0000, Lucas Tanure wrote:
> The kernel reads only the first rates of a clock and then the last one,
> which should be the maximum. When asked for only the last rate, the
> Amlogic T7 firmware returns a wrong one: 1704 MHz instead of 2208 MHz
> for the CPU clocks. The CPUs are then limited to 1704 MHz.

Hi Lucas,

> 
> Reading the full list returns the correct rates.
> 

This LGTM, and since your last quirk was needed also on Rockchip devices
at the end, I double checked this issue on a Rock5B and it seems immune.
(at least on the FW I have...)

Anyway, since your previous quirk was instead needed also on Rock_5B and
there was no way to activate the same quirk on multiple systems with the
currennt quirk framework, I made a slight modification to the framework
so as to allow for this AND I have also re-ordered quirks alphabetically
as suggested by Geert recently...

...so in a nutshell, to avoid conflicts, I will include this quirk into
my Quirk rework series that I will post soon.

Reviewed-by: Cristian Marussi <cristian.marussi@arm.com>

Thanks,
Cristian
