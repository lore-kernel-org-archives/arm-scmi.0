Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796384170;
	b=S4f96X5bemu4nlTwDDg+24eTUyFTzSt8v0b6B8fCUdsfB8gFRqVl3P8XJ473ipT4atR1
	 4mr3RYO+3Ta8uHYtbFPFGR91kcLrmadYkdTcV+7z3KIeRQk8sc5H2/FJJagTd30wzA7SP
	 tXR8GY37assm7FqaQKuiINzt2IZB//4NFWMSiW7iUViVLoC8QCxTA+gmVaWvpaMfwMlMX
	 D3UJmSSYBbyHM5tIme4tbvJPjzidK2rOU0XR3muruPl5AB10vEosSmD9ynjBvgXCq/qUk
	 Z4Ov77DsXsnCQBSEg30PEMeQVDnxlPpq5DO6r7tLhLzRtO76feYD5zYC6biLlDKaEMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796384170;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=BUV454BhBhwPFye+RifQvjOSEAYTNz66Dka8oUVtDQQ=;
	b=NRSO7FuGvL7FlbtQ74a1hp2sM9xKPeuyVf1HtDzDPc1jUPCpCB4gHdHoNnedgWJCtr01
	 NwF1tKwcRR53w3yFmUsThV0QPBE4SW1xhb4PQXg7OHXFCCVlp+D8aZUhXC0LKjtJNP1j0
	 pHfoeYJezG5dZEb3K3su09F5loEz7wjVTLNSXpHnIKj28Jeak1HNjGHPM8YDv1wybVs+N
	 yDbiIWiyXt5+BnEJmE7B1c/S2ZbfJVCJhUaolyWagvvEiwTPMfRHg7zbPxugBQGnGi3AU
	 D3bOzeLyZuvLxfxUSgqnDfJn4cXgIaM18uHyum1S5XXa8hyxCGEg3TJkrq+Ejdh4juw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lKHPVLRF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 4E67C606A32C;
	Fri,  4 Dec 2026 11:36:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E67C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=lKHPVLRF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id EAE831655;
	Fri,  4 Dec 2026 03:36:06 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 95B503F632;
	Fri,  4 Dec 2026 03:36:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796384169; bh=plintFvleb35D3Zm1+oLCCfg0W30RI80SpEZCrC3nC4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=lKHPVLRFiQahhMPhzohJsuKEld1xaAbTnZRYCRfse0mKcDa8v1migR1Kmi9tTyQlq
	 39gi6rcS7p3lMUVpgEN3aesD77xIreVUzcQDwPcl4MBWv6oBPopiG+28tmkkUSs0We
	 xXTBigAjw3883i8KZHNDiwpkp5EUFag2mSpb1Tls=
Date: Fri, 4 Dec 2026 11:35:57 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>
Cc: Brian Masney <bmasney+clk@redhat.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Cristian Marussi <cristian.marussi@arm.com>,
	linux-doc@vger.kernel.org, Alberto Ruiz <aruizrui@redhat.com>,
	linux-arm-kernel@lists.infradead.org,
	Christophe Lizzi <clizzi@redhat.com>, linux-clk@vger.kernel.org,
	linux-kernel@vger.kernel.org, arm-scmi@vger.kernel.org,
	Eric Chanudet <echanude@redhat.com>,
	Enric Balletbo <eballetb@redhat.com>,
	NXP S32 Linux Team <s32@nxp.com>, Jonathan Corbet <corbet@lwn.net>
Subject: Re: [PATCH RFC 0/2] firmware: arm_scmi: clock: stop discovering
 every clock at boot
Message-ID: <axKlnR6Mz6wt-Edn@pluto>
References: <20261113-b4-scmi-clk-on-demand-v1-0-7fd162097b57@oss.nxp.com>
 <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>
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
In-Reply-To: <f04dd615-665c-4b29-bcda-f05a01fa5317@oss.nxp.com>

On Wed, Dec 02, 2026 at 10:04:15AM +0200, Ghennadi Procopciuc wrote:
> On 11/13/2026 3:27 PM, Ghennadi Procopciuc via B4 Relay wrote:
> > Hi all,
> > 
> > At probe, the SCMI clock protocol and clk-scmi discover and register
> > every clock the platform reports, whether or not a Linux consumer
> > references it. On platforms that report hundreds of clocks, this can
> > add tens of milliseconds or more to every boot.
> > 
> > This is sent as RFC to get feedback on the direction before a final
> > version. The questions are listed at the end.
> > 
> > The problem
> > ===========
> > 
> > For each clock, probe sends a fixed number of messages:
> > 
> >   - CLOCK_ATTRIBUTES, in scmi_clock_protocol_init()
> >   - CLOCK_GET_PERMISSIONS, if the platform supports it
> >   - CLOCK_DESCRIBE_RATES, at least once even with the bounded iterators
> >   - CLOCK_POSSIBLE_PARENTS_GET and CLOCK_NAME_GET, when applicable
> >   - CLOCK_RATE_GET, from __clk_core_init() at registration
> > 
> > The total cost is about N_clocks x messages_per_clock x message_latency.
> > It grows with the number of clocks the platform reports, not with the
> > number of clocks Linux uses. Three properties make it worth addressing:
> > 
> > 1. It is paid on every boot. The result does not change between boots
> >    with the same firmware, but nothing is cached. Every cold boot, warm
> >    reboot or kexec pays it again, and so does every VM that has its own
> >    SCMI clock provider.
> > 
> > 2. It is on the critical path. scmi_clocks_probe() runs synchronously
> >    and registers the provider only at the end. Every consumer of an SCMI
> >    clock waits for the whole set to be discovered, and through fw_devlink
> >    so do the devices that depend on those consumers. A storage controller
> >    that needs one clock to mount the root filesystem waits for hundreds.
> > 
> > 3. Most of the work is for clocks Linux has no use for. SoCs that run
> >    several agents or partitions on one SCMI server often report the full
> >    clock space to every agent. An agent may have only a dozen clocks
> >    referenced in its device tree, and may not even be allowed to control
> >    the others, but it still discovers and registers all of them.
> > 
> > clk_disable_unused() adds to this. It walks every registered clock and,
> > for clocks with an is_prepared op, sends CLOCK_CONFIG_GET for each one,
> > including clocks Linux can never disable.
> 
> Hi Sudeep, Cristian, Stephen, Brian,
> 

Hi,

this seems to me in general a good optimization for a known issue in
the scenario you described; the concern, and the source of never-ending
debate around this kind of SCMI issues, is usually WHY the FW is exposing
such a huge set of clock to the SCMI agent for no use ?

Ideally the SCMI point of view is that a clock (or any other SCMI
resource in these regards...this has really been raised before for other
protocols) that is not supposed to be used at all in any capacity by a
specific agent should be hidden by the SCMI platform server from the view
of that agent, since the SCNI server is supposed to present a per-agent
view of strictly the resources needed by each agent....
....this has been usually ignored on a number of FW implentation to
ease the implementation itself, but is means basically that you are
presenting a set of non-contiguosly numbered IDs for such resources...

...so if we are gonna allow programatically such partially out-of-spec
behaviour and employ this optimization, we have to reason about what
could go wrong while doing that, since most of the protocol enumeration
logic across all the SCMI stack has been originally written assuming a
set of contiguos resources...I am not saying that is necesarily broken
all over the place but it is worth considering...

Thanks,
Cristian
