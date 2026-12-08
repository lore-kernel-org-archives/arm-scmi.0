Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796742357;
	b=OyOyWIPDGAe1xa10fqZ8dR9C5UIyRkjNSh7XLyDCuCLSu/EH23hsS/1yyi8N8GTocvcC
	 EKJ4rBvkhcCK+YVZvSOf+d/u0Hkz2uoh6bCnN2MK9JPV8iDTyIMGVFf2ZTFJJVVEf2gaJ
	 CIyRHIYzhEU83EiD4PsRcrl7KVt+l1tjw+kmsxf5/Y6ieOMYxNKacCOy2PHzHb22KZ+FW
	 7wHgXUQoLsgdXu972c8p//61HnTpYAR6SNnsOMd8Lqphxm2CvHAkNQtGwbOBTgUVCCYtq
	 A8eSTCPvx8j05Ks+TB4iyZK4iDv7rigNrrzlgoj+f5nrpBZ6/lRcfI2+DbOUTe9H83w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796742357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
	b=sbxGNzjcFxBAVu7IkQzgh+APEPU+vGvNEZFXdjvt+waZcAJH3wU57iF00Vk7opW0kk1E
	 KI5UHQ9wVvW49OTvZ4aAtElRaW6WxCu6ZT9x9Jw21pzoNYujIBIpKKgI3a9KeZgJt5QRC
	 BRrrryZVypnjncmBT5MJCRuTDPJlS63PFLjanmAY2waWAWOFrS4RI5ouUGPwgBPCJa/9a
	 QyLGe5f4a5GX1sEkvb83FlVIfjonN1E9lEEHz5/+k0lD1u2jh2jQQsNMUwOpPMhiDFI8N
	 +ZqRjrVMbZtV3brTMz97vQeFHHzhOyOhZf9x3A7C2f0hvoSaaOFrB5qJoQDaxZ52pxA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i0k7GX6k;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9808B606A31D
	for <arm-scmi@vger.kernel.org>; Tue,  8 Dec 2026 15:05:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9808B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=i0k7GX6k
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so7587043c88.1
        for <arm-scmi@vger.kernel.org>; Tue, 08 Dec 2026 07:05:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796742356; cv=none;
        d=google.com; s=arc-20260327;
        b=WgEsvPyhAYenP6UwDCp3j4plGYwznT0t7POYqXwr/NFoxiRGH+as49CuR19Gm9pdpe
         SFEAG0A7TQy0SlbsqsuE50PBG/70X6Bjf8ih56xNwn4G3jzhdlFgz0DShRxe6nbTQwav
         1tToRdcXU1RpFFeFL2oiM1blYEXLf37hnaaAgt0ewUOm0UrLdnwBGKVLcxLhBPXzaNS1
         Kn2jl9kC/cAvHw41/YmkuhjcaVn8YPhjpdQxnNqrwO/J26jdJNklfkSTtNqEoN6LbqXX
         ysv2dQk/VPutDr1kclUYitjlBTezgxUOcBOMcJ+7GeQkVwUnoo6E1bhd3dkumRNpq6EF
         IlOQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        fh=pJhqSe5DiO5FAVLTe9Fl2loL/aX0gKYlqeFy8blRUe8=;
        b=lEbvCrWpx8my4kb6lapDHxal7Sk0X6r5n393S7MuRemgmPwUf4rNIj1ypWglVZT6Sx
         r6E20fqaJx0/jNgPz67a1zT7Br6zjDhsNIqvoVW2xsf+ojr933pM71Gb2jDQ2cFmlQL0
         D26ZoLvL8uckLiPth9bOm6PPjShHV4UDclsOJL63xWaep4uGV1/zL3lYlTsSJRd89y3a
         gYVJGo9o6cTkbaL+0s17k1QWfC6hJhBSJ2HQJZBvYOt3U3VwYZGyAJfDYYldi3LtarZR
         oEtsoP+JjX3040AqdIr6pKRWsatKNUYnChe72yBPbmoFI+tLrgF9khPZlxVwjRIesTce
         qW8g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796742356; x=1797347156; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        b=i0k7GX6kvTrhmemnQG2/Fo/uEjxTZBjRAfclX+R6PBRW3AtrdjY3Pu+ubn1isExMGJ
         N6cIeRH2psNirHGOxUHWXKAKez7Gd57LkK0f2m0vtkuLQfztLn00kw6mo4j4pVzXl6iS
         gqA1D1IEtjU4ukEwCRwUP1Tik+lrZ2mCCgpOqKo9JJGmP/HS14boLYHIsNaUm7+prrYN
         BKibVR7CxrfWsVhNF24vFMRvYPhDxPd5F9cBKeR+QUzgdkwIcvFPCWrt43ib2JU8Mu4Z
         Zz6efcQciqUbk7AvjCFxeTFBqfcXSh5pce6Rd+45wV/2LfRj8//s2Mgh8QaAfkIzE1vH
         ECsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796742356; x=1797347156;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XT/Su7PVIRp2MNclAynypho73a4stluDO3FaEJMUko4=;
        b=SRjmEX/jhASg7GXfReC3EIIyE+RHWhjcRG7TRS/OitvNBSaFx/bLCbNr08lJm0rmqz
         c7IARrgRLjCErwTcbjipecwNmwaEZaCFJVN/SyJfAwCRANZYlHZEkhB+WZGbwnDsGoTJ
         e9mxdwYANIIINTcC5OR3454mSiE+pcVH3124d4CWfYiWuSLHRoyEjdvSIlAi/e64h/eF
         J3JVat4E/O8u2KETcw5NHw+eOeARMl83LZ9AYbiOyegaKDfZ6QedNWrO0+fXmCT6q6D3
         XOuLUAYxxfZH+MHhboF/XV58Oq96RIhiMnGQdEkK0wMDs6j+cpKL8Hv+FjeeyECo+1DY
         S9Iw==
X-Forwarded-Encrypted: i=1; AL+hErEK+bX/ebt46NfUJ2nwrRQ5bKeS0c3yzLRkobYaqFM5ZyEnvpSe7SOZ//eNopAR3dg5znRMRJuzTg==@vger.kernel.org
X-Gm-Message-State: APuU4Z8svlkLTIEJA20VcyRM7kl4hgkHwNqCz+8GjJRHr6PoqIzqotSd
	y51wuY1mQ57+WhHd1/SeTx1kiargGqfhs285GixFFfmPa6TSZTxH27eyS//1u0lGLSufn+j/o5Q
	DNizroJteAhBx21Vspk0RuAhQeIz1LRoEF+P4OX7bew==
X-Gm-Gg: AZFdTZfgAc2R335ox6UyGxoGP5wKlK2oRzDe5SCiC18D5G7dh+e22YqIpJGXjKS5EP8
	UTXIvrrlO/Ip+2mqaox25kK7OUkMtJ40fHFzHGctxwLBwH6AB9YqzYLi0C19ufppfveK5aN/0kQ
	rQceUo5SVzJc7N08C0KEZu0A3oZmQc6mw20xme0mPbe5q3ay580qNqBOVvpdyvliGUKp+vst4gu
	HviBA3nON+wtUCmWlIwxlnwznJTNkCWo6dkZmy58DneJbkhM2NlkEr0CvfNGQhbxQZa/s4WXi4T
	QhvEF7UOOF9DekeuQLKEDP2OuIeAqSB8EsWT8RZJIi14uJ2/RrMBU56E2rHQBnq2aHejvEvNOSa
	Xr/mx31XA2Ea2zyimjYLa6haq/yVS3YhOBvooYpOmy/ReFb8cjCCA9lenPEUgl/h79AwhdWXxbs
	uHXcHakWwD0VpdSfzWoT3r/cNf
X-Received: by 2002:a05:701a:845d:10b0:15e:6541:3099 with SMTP id
 a92af1059eb24-1b5d70c485fmr15656500c88.7.1796742355416; Tue, 08 Dec 2026
 07:05:55 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-nbelin-scmi-p2a-free-v1-1-030e1cbdf4de@baylibre.com> <axfvVUdsGCdCSnA-@pluto>
In-Reply-To: <axfvVUdsGCdCSnA-@pluto>
From: Nicolas Belin <nbelin@baylibre.com>
Date: Tue, 8 Dec 2026 16:05:43 +0100
X-Gm-Features: Aa3M54rCIZj8Ter2sjKV7V5ak0wlZL8RFoxIcgb9iTjBujb-MQr4NRLzV9MenHM
Message-ID: <CAJZgTGFCHvsfWwh+_PLc3O8LX+Ay+U_FNSsc--40BNqLRycQ8A@mail.gmail.com>
Subject: Re: [PATCH] firmware: arm: scmi: Mark the mailbox P2A channel free at setup
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Jonathan Cameron <jic23@kernel.org>, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, clegoffic@baylibre.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Cristian,

Thanks for the review,

Le mar. 8 d=C3=A9c. 2026 =C3=A0 12:51, Cristian Marussi
<cristian.marussi@arm.com> a =C3=A9crit :
>
> On Tue, Dec 08, 2026 at 11:42:06AM +0100, Nicolas Belin wrote:
> > The platform only writes to a free P2A (platform to agent) channel, and
> > the agent frees it after reading each message. Nothing sets a channel's
> > initial state, so it can start busy, for instance when its memory is
> > left uninitialised. Such a channel is never freed, so every message
> > sent on it is dropped.
>
> Hi Nicolas,
>
> Correct, but the SCMI Platform server, which would have been up an runnin=
g
> before the Linux Agent, and which DOES own the P2A channel initially, sho=
uld
> have initialized that bits to zero right ? since the platform is definite=
ly
> the initial P2A owner at the end of boot.

Zero is actually the problem: bit 0 of the channel status is "Channel
free" (4.1.2), so 0 means busy. On our platform the boot loader zeroes
the SCP memory before starting it, and SCP-firmware only initialises the
channels it completes, so the agent finds its P2A channel at 0, busy. To
leave it free, the platform would have to write 1.

The spec does not say who initialises the channel status, only that a
busy channel is owned by the callee and that the callee marks it free
(4.1). Could this be settled in the spec, with the role of the platform
and of the agent before the first message?

>
> Moreover the P2A channel is unidirectional so the channel busy bit could
> only have been set previously by the platform, thing that is not possible
> if the platform has just boooted, so it SHOULD be safe for the platform t=
o
> just zero initialize that bit on start...
>
> Having said that, this is clearly the best way for the Agent to setup
> things properly workarounding FW BUGS...
>
> BUT...
>
> ... what if there was really an initial Notification sent by the
> platform BEFORE the Linux Agent booted and that notification is now
> pending in the P2A buffers ?
>
> This patch solves the issue on a non-INITIALIZED channel with spurious
> bits BUT kills any early pending notification delivery, or am I missing
> something ?

Notifications are disabled by default on initial boot of an agent (e.g.
3.4.2.7, "On initial boot of an agent, these notifications must be
disabled by default to that agent"), so the platform has nothing to send
to a starting agent.

>
> > The agent owns the P2A channel while it is busy, so free it at setup,
> > before its mailbox is requested.
> >
> > Fixes: 4d09852b6f01 ("firmware: arm_scmi: Add support for notifications=
 message processing")
> > Signed-off-by: Nicolas Belin <nbelin@baylibre.com>
> > ---
> >  drivers/firmware/arm/scmi/transports/mailbox.c | 3 +++
> >  1 file changed, 3 insertions(+)
> >
> > diff --git a/drivers/firmware/arm/scmi/transports/mailbox.c b/drivers/f=
irmware/arm/scmi/transports/mailbox.c
> > index b12bd07c2867..2c2c904236e0 100644
> > --- a/drivers/firmware/arm/scmi/transports/mailbox.c
> > +++ b/drivers/firmware/arm/scmi/transports/mailbox.c
> > @@ -212,6 +212,9 @@ static int mailbox_chan_setup(struct scmi_chan_info=
 *cinfo, struct device *dev,
> >               return ret;
> >       }
> >
> > +     if (!tx)
> > +             core->shmem->clear_channel(smbox->shmem);
> > +
>
> Indeed, here you are clearing that bit even BEFORE requesting the channel
> so before any possible P2A Notification related IRQ is served (in the hyp=
 it
> was a real pending Notification)...
>
> ...but in turn this opens a can of worms I think because the SCMI core
> initializes all the available channels BEFORE allocating the pool of free
> xfers...so any such early pending notification would be lost anyway O_o
> (in that case a clear channel is issued from the core before bailing out)
>
> And having a look at that logic, it seems apparrent that indeed the
> channels needs to be created BEFORE scmi_xfer_info_init() is called to
> allocate xfers (like it is now) BUT at the same time those channels
> should NOT be activated until after xfers are allocated...logic that is
> currently not existent...
>
> So, on one side your patch kills a possible early pending notification
> while trying to fix a FW BUG where the platform did not properly clear
> those bits, while on the other side we would fail to process such first
> early initialization anyway. (but clearing the channel)
>
> Am I overthinking ? :P
>
> Last but not least, this patch workarounds the problem at the transport
> layer in the mailbox transport driver, while this bug would affect any
> SHMEM based transport, so if we decide to proceed on this path and have
> the agent clearing those bits at channel setup time while ignoring any
> possible killing of real early notifs, I'd say that would be better to
> for this clear-ops to be done at least somewhere in the core, after
> channels_setup is performed for all transport, by using scmi_clear_channe=
l()
>
> ...and I would also throw a nice FW_BUG printout whenever that bit is
> found set on agent initialization before clearing it...
>
> Thanks,
> Cristian

Agreed, I will move it to the core in v2.

I would rather not print a FW_BUG, as the channel is busy at every boot
on our platform. What do you think about that?

The channels being active before the xfers are allocated looks like a
separate issue to me, so I would leave it out of this patch.

Would that be fine with you?

Thanks,
Nicolas
