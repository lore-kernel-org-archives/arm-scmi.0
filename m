Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753397;
	b=uz3x62HTD8sHz1RyokyRbnYbbY81MOeAPEH7a97eo2iogo4cOPFsOJlU8pUr2Ssj6uXu
	 uk3m+w5a51//MKbkkHkvlFWpNI6SdxNAR//y+dmSUlewl2cGvuWM3JkLKAZef80WxRltb
	 UOj/tPCreoFFI0zipeSoQuWN+gjdEvW98oyjAfQSv4Q0jMv8EZSrs+tRsQXREGmlFevXb
	 eZ5bVkOGomVZUNWUB6A1P8AhOBF2E5MHhpT3yvfks1ClILQSEkpO+Y2fUiAUFYyI/jxhl
	 QBopjEVj+X8BmkqWPiFiahH/IycNL1J0/pqSKL7CcsGNFYq8VFthI5L8npXx5gKoo4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To;
	bh=0MZFQc2v8W5M3k6Xgw7x5ginqxTcjnAXzmS0d+i4l7g=;
	b=0xNnJsn1WKPMJqPJBKHi0BT0qaaP4JEE6XCZxXyLQeV8ITIWwE6cBDCUykOniWcghd4L
	 3CJ+rOzlSV5ZIfyAmdF78KuX19LMMN0wxKjxk2Hi7RF96Raj1eGBR6yHT9lQS4uCDsldk
	 mhtGDEaozhgBsMTyVsqRvntnWeIy2jZEhcIPFJ0wnnwZaE+brWH4BnQ2guUlhW+r1hNQj
	 PgYGc5TqlUiqiCl57NRcZc2CvKY050U4sDwj8r+4QT6jMMoLAMf8j7+PMxxkSoaZUvEGD
	 cZmPQY2ApoA5ajQxVDBmBnx61Rq+x9CGLn5RA1uI1PR2s1IzEwygULJlQyZ8hHrWfbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rJ0VKQCX;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E211E606A31D
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 18:09:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E211E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=rJ0VKQCX
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 190811476;
	Tue,  8 Dec 2026 10:09:53 -0800 (PST)
Received: from pluto (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 402DC3F86F;
	Tue,  8 Dec 2026 10:09:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796753395; bh=xQvRXX6rDKGakeuHMH0Nh9bh7y9KWlB5gdth9yUvjkg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=rJ0VKQCXg6Yt+F6d/jDWjEufWUBEmCSTZAHgc67iaEKH7z/EpgWW8t+A1sG7GurKq
	 Di24GDm7zPxJmkqfmslLHOjIWOiK6XdH3NbcqtPflwH/BaDSmyxHhUptv2192ipqhZ
	 WdZmsC6f/SP6ikQ/lp/nDWxYz/Ey8m6pJjD81heE=
Date: Tue, 8 Dec 2026 18:09:51 +0000
From: Cristian Marussi <cristian.marussi@arm.com>
To: Nicolas Belin <nbelin@baylibre.com>
Cc: Cristian Marussi <cristian.marussi@arm.com>,
	Sudeep Holla <sudeep.holla@kernel.org>,
	Jonathan Cameron <jic23@kernel.org>, arm-scmi@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, clegoffic@baylibre.com
Subject: Re: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free
 at setup
Message-ID: <axhH77dzbAEwyNGI@pluto>
References: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com>
 <axfvVUdsGCdCSnA-@pluto>
 <CAJZgTGFCHvsfWwh+_PLc3O8LX+Ay+U_FNSsc--40BNqLRycQ8A@mail.gmail.com>
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAJZgTGFCHvsfWwh+_PLc3O8LX+Ay+U_FNSsc--40BNqLRycQ8A@mail.gmail.com>

On Tue, Dec 08, 2026 at 04:05:43PM +0100, Nicolas Belin wrote:
> Hi Cristian,
> 

Hi,

> Thanks for the review,
> 
> Le mar. 8 déc. 2026 à 12:51, Cristian Marussi
> <cristian.marussi@arm.com> a écrit :
> >
> > On Tue, Dec 08, 2026 at 11:42:06AM +0100, Nicolas Belin wrote:
> > > The platform only writes to a free P2A (platform to agent) channel, and
> > > the agent frees it after reading each message. Nothing sets a channel's
> > > initial state, so it can start busy, for instance when its memory is
> > > left uninitialised. Such a channel is never freed, so every message
> > > sent on it is dropped.
> >
> > Hi Nicolas,
> >
> > Correct, but the SCMI Platform server, which would have been up an running
> > before the Linux Agent, and which DOES own the P2A channel initially, should
> > have initialized that bits to zero right ? since the platform is definitely
> > the initial P2A owner at the end of boot.
> 
> Zero is actually the problem: bit 0 of the channel status is "Channel
> free" (4.1.2), so 0 means busy. On our platform the boot loader zeroes
> the SCP memory before starting it, and SCP-firmware only initialises the
> channels it completes, so the agent finds its P2A channel at 0, busy. To
> leave it free, the platform would have to write 1.
> 

Oh yes, I was mostly sure to have messed up which state was which :D but
the core issue remains that nobody initializes properly that channel,
after the bootloader messes all up...
... indeed now that you mention it, I sort of remember that the SCP sets
the channel free on completion only, but it seems to me a bug at this
point since on first usage SCP is the initial owner of the P2A so who
else should be in chsrge of initializing ? ...certainly not the bootloader
that knows nothing about all of this

> The spec does not say who initialises the channel status, only that a
> busy channel is owned by the callee and that the callee marks it free
> (4.1). Could this be settled in the spec, with the role of the platform
> and of the agent before the first message?

The spec anyway talks about ownership and given that nature of the 2
channels I would guess that after a boot the first ever owner of a
channel should be in charge of its initialization:

 - A2P starts with the Agent owning the channel and the Agent is the
   only entity that can relinquish initially the channel since it is
   a bidirectional channel used to send command request that are
   initiated from teh Agent..so I'd say Agent must initialize properly

 - P2A on the other side is initially owned by the platform which is the
   only one that can send a notification and then waits for the channel
   to be cleared by the agent..so it seems natural to me that it should
   put the channel it initially owns in a well known state


...but I know I am barking at the wrong tree :P

> >
> > Moreover the P2A channel is unidirectional so the channel busy bit could
> > only have been set previously by the platform, thing that is not possible
> > if the platform has just boooted, so it SHOULD be safe for the platform to
> > just zero initialize that bit on start...
> >
> > Having said that, this is clearly the best way for the Agent to setup
> > things properly workarounding FW BUGS...
> >
> > BUT...
> >
> > ... what if there was really an initial Notification sent by the
> > platform BEFORE the Linux Agent booted and that notification is now
> > pending in the P2A buffers ?
> >
> > This patch solves the issue on a non-INITIALIZED channel with spurious
> > bits BUT kills any early pending notification delivery, or am I missing
> > something ?
> 
> Notifications are disabled by default on initial boot of an agent (e.g.
> 3.4.2.7, "On initial boot of an agent, these notifications must be
> disabled by default to that agent"), so the platform has nothing to send
> to a starting agent.

That is a good point BUT it is no more generally valid since SCMI V4.0
Telemetry allows for a platform to start with Telemetry enabled and
allows for some DataEvent that cannot be collected otwherwise to be sent
as a payload via a Telemetry Notification even if you have not asked for
anything...so you could well receive notification messages on P2A without
having issued a single command.

> 
> >
> > > The agent owns the P2A channel while it is busy, so free it at setup,
> > > before its mailbox is requested.
> > >
> > > Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications message processing")
> > > Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
> > > ---
> > >  drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
> > >  1 file changed, 3 insertions(+)
> > >
> > > diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/firmware/arm/scmi/transports/mailbox.c
> > > index b12bd07c2867..2c2c904236e0 100644
> > > --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> > > +++ b/drivers/firmware/arm/scmi/transports/mailbox.c
> > > @@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info *cinfo, struct device *dev,
> > >               return ret;
> > >       }
> > >
> > > +     if (!tx)
> > > +             core->shmem->clear_channel(smbox->shmem);
> > > +
> >
> > Indeed, here you are clearing that bit even BEFORE requesting the channel
> > so before any possible P2A Notification related IRQ is served (in the hyp it
> > was a real pending Notification)...
> >
> > ...but in turn this opens a can of worms I think because the SCMI core
> > initializes all the available channels BEFORE allocating the pool of free
> > xfers...so any such early pending notification would be lost anyway O_o
> > (in that case a clear channel is issued from the core before bailing out)
> >
> > And having a look at that logic, it seems apparrent that indeed the
> > channels needs to be created BEFORE scmi_xfer_info_init() is called to
> > allocate xfers (like it is now) BUT at the same time those channels
> > should NOT be activated until after xfers are allocated...logic that is
> > currently not existent...
> >
> > So, on one side your patch kills a possible early pending notification
> > while trying to fix a FW BUG where the platform did not properly clear
> > those bits, while on the other side we would fail to process such first
> > early initialization anyway. (but clearing the channel)
> >
> > Am I overthinking ? :P
> >
> > Last but not least, this patch workarounds the problem at the transport
> > layer in the mailbox transport driver, while this bug would affect any
> > SHMEM based transport, so if we decide to proceed on this path and have
> > the agent clearing those bits at channel setup time while ignoring any
> > possible killing of real early notifs, I'd say that would be better to
> > for this clear-ops to be done at least somewhere in the core, after
> > channels_setup is performed for all transport, by using scmi_clear_channel()
> >
> > ...and I would also throw a nice FW_BUG printout whenever that bit is
> > found set on agent initialization before clearing it...
> >
> > Thanks,
> > Cristian
> 
> Agreed, I will move it to the core in v2.
> 
> I would rather not print a FW_BUG, as the channel is busy at every boot
> on our platform. What do you think about that?

Well, yes I can understand given that nobody will ever fix this...

> 
> The channels being active before the xfers are allocated looks like a
> separate issue to me, so I would leave it out of this patch.
> 
> Would that be fine with you?

Oh yes definitely, I was only thinking out loud and flagging this to see
if there could be sensible interactions with this issue.

Thanks,
Cristian
