Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796901143;
	b=tXPp/pJsGjN27nOvC87gjVMmJrvJeEvcO2+ES7TnDwY1ZOGUR8zj6pEgoAy9FWx/rO/M
	 E3DUn8Hm3OmuSGeQUal/9AzDxmUXk9A+8sxAmZj8VljiWKTDkhHmHWqw7MEQBMB/BUJIR
	 SOqiyL5iANvqGqSa3ZLGl0iHe2Fsza3Oq/BuR2eP+Bg2A+RnMD70xjLHzE5IMe6YSzhoS
	 HfwrvNqtxD2ItPXt/ec6qpYTuy/R2+hbz456qv9FGU0V1GswHItTv4qc2V3sfyL3/ELae
	 KNob3OI9mOSwoOZrB6ouuP2G7LTCrXXwBzNjKjNukmFM8ADffJ7PKBWYR57+vG/cYVQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796901143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
	b=1fmqtOGcd2E5Hag1kiAivcMBXKfNz8ctgQZeozHtvUgFfFvFOVWIB9c/3pd+kfnZ3buD
	 XCu/jF05EkwsqggidViwDmhrGYPcKHKhONYi/5Tgmt73EKO3Kgr8u+jDXdZg7/GJAV/tH
	 yFiaxJLV2PEyftyqKZyKaAEPpNUOOTy6cQXAH3PbDGOw4XQqkuISGyAP3/siQlAA/gieu
	 7FfaNq5MnmKfVzMrBu8OAuXt4I7jnmUSlKBsdffB6YQbN1CFH/yJ9i3kmj25FcxYiTyzZ
	 +kbCRcbkvuZlSwVnCstISjB1gmJsAoY7PzXl8ojSbBaVmphnKuM7q0w7Pt6FgQW8a/g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.182
Received: from mail-qt1-f182.google.com (mail-qt1-f182.google.com [209.85.160.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E687606A325
	for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 11:12:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E687606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zoG+Dpqy
Received: by mail-qt1-f182.google.com with SMTP id d75a77b69052e-5593a1c6c2cso1947371cf.1
        for <arm-scmi@vger.kernel.org>; Thu, 10 Dec 2026 03:12:23 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796901142; cv=none;
        d=google.com; s=arc-20260327;
        b=jrT5ICSxXT7dXkV7I0/c4V4KTWLMFD8bvSi52pnDqvfyUxLskrrXjjVI0cgfadqx1s
         yTDvpz343kvbwLx2pz3c9xjYBnvvdxqlo7a9KC59B5lUnVVTnHiTEqPCxQ8YHQ6PBEoc
         H5EMNy8EDTHcZTm3hJgHZ9U4QF5uQUkQt7fXHkjEqd6WhPlDMnvDDwPY5GzCYt18e70O
         pJJBrr5Q6EvBCeLyWRvvEZY/DRc/7ThiUYVWW4OeIqyPIoWwZCpRlPq8lKtIIgkC2qxV
         c94lmAv/h7uxPB4Y8HsdJ5YFgPN9KCU9pLf5iaGuoIRL60Es8pvn5hvUS4Acopt6uRpU
         CXgw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        fh=H33kg6u6HALB+yMbW+Y6Hro4zgcsSa72qDYumInjpik=;
        b=A5jaXRgAMqhJ3LcwY1qNXwcL4mKeHPt284oY0htvbRq7ctbDFcrmFqj1uKCQhK5Iz+
         r8nyLxvBphidxau7n99ahq2bq18Me7P+wN8H6yOXhWfXCQTeIlQUdCqrgAmo5OsbzrzI
         /FNrS12lVa12CLqXYha2RLi7S1rWvYlXV7kZIiC5B1xSKcM/q6j2D1UOEKyzZIhHPQOl
         jF9ipwTIvi7pUvTesFtWsy1lyo2+qUr9XDY1vgtWoUFBUcG58vCxRvm7Z37ItaDcTckf
         aJ7FzJ5xsohGAvTSyuDf9bHUYhuHuUCt7CBLhM7+Pdl41rBv4I4t9QmjfMiFXztHanu7
         obtQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796901142; x=1797505942; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=zoG+DpqyEeH2ELKFMUsxmebdXlZ2VUMH0wJ+1XZmZhJiaqXjKNzjZqKsudVJ/UTInl
         y/w9wQWmONZvveJ6oXp7uVZBXrDX8M/QZSqM0PvFCOFrHqzZ9+UPoXRT2Y0Srns7/+Uj
         n0j15yCU1oHfcbbIo7Cj6kiRsqvEC3u2wRwwkzA7ypO9uZ8FI/LW5VzbX32fHiwIghSv
         he825ceOlQ2aca/scTl3NcQfVte7Do28360II6QmK32LJOZDJdptxr369JxJ8BNwg+Vj
         Fj6X2ZW7y88dhJUNrPzsrYcwZVWh7aexe1THoW/xo95iyQPesLDaZpRPuGxx52pG3Idm
         z1Iw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796901142; x=1797505942;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=v6tLX0Zs59pKU5ctAea9K45VA2HHbSslOXySRFgWECg=;
        b=q4cIv2/F5TBE01wzk6TtLay5FB5o7MrZ75vu+8iEjRGJIGq3DBysb1bneADLwr1PPK
         z2lEVbNXtfLG8HJo4r5ZThWx52io62eVKoMHQ3BnDdm926v1jnEP9SpFN8s3+OZXP0vI
         XUxp8F84cPFEP2d1N+Jy1GUZFFHMqRNMqMmDa47QyzpoLUTjBmSFLEljH3w9JSCQTg4O
         /3K1ge2+KKuEziWCvPO3FAi9trb+W66Mj1L/KKbe2+a32hqhH7Z3/Wq0mEWjuENAykjW
         PfSWvaVGwwX7kfa7+QpGoFAOpZ0TNIqrB+UZs4xE1z2OtfNtNlI5mf7bgnnWUfxZpqOR
         PETg==
X-Forwarded-Encrypted: i=1; AL+hErFJVXT1puq1CWUYUga05cKjwZJF0t0QG5eZDcVkCOvlTnUoQ9TLY6x9dhQEstoLkf/Rchbergjy9Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z91lgsIKmVfD9qkwot+7YHImoz9dQwZozpStlnWQECDG8shuDAn
	GqJpw2zwhS7zStTklVz8qw1fPDhRLc5AYdboirzNaLPtSFjaXAywXGuZ/+rPUS67eJSqw53OjN3
	31METG86cYlpkqWf3Rj467Oo+f1ryIIk=
X-Gm-Gg: AZFdTZd5JL6ZGNiMohohFr6t3zSkAlwddhyi89nDV32/1MXuapYxQ/a3/PkojhB1zL/
	Rjj+UtsW+/ZiqYZyy2MF5mPCiiZl3YBBzKrZV/bWzM2xd1MGejQgHwJIKq+yCoudG91klqVfgt6
	VL9yeO6ax3JtZGQ/FJROAFbwdDAoy9MtbXe74mXcXNuXKwZzpTHa6+JtV7RcXK+Rq57Y2oSKxHV
	4WOGO+Tq7MEggBZRBmLe0jTdKhh7GRhoqS3oGQwXPJFscCWCP2NIny25GgjSqBtvgnHutcukr7w
	ACsyO4rQINy8b8BEsgRYpoZujKQTQxuO98v0mgRQD4sGB0geftBU67t93VS+d6bNK0DxUCkpZ0g
	vXOdKA7K+1aeyHbpBPAJ2azAobLw3PX9k3Ib8tyut2mXWQVLJEOF+w99nQes=
X-Received: by 2002:ac8:4044:0:b0:55b:aadd:32bd with SMTP id
 d75a77b69052e-55e7d98e219mr86469271cf.2.1796901142043; Thu, 10 Dec 2026
 03:12:22 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208-scmi-cfg-v1-0-d5c3308f348d@gmail.com>
 <20261208-scmi-cfg-v1-1-d5c3308f348d@gmail.com> <axkeGUesWDN0TMXc@pluto>
In-Reply-To: <axkeGUesWDN0TMXc@pluto>
From: James B <jbuck2005@gmail.com>
Date: Thu, 10 Dec 2026 06:12:10 -0500
X-Gm-Features: Aa3M54q1jpxP2dECbxznkNA3uplTSoGwQOb7ty2NcN6yEZSXqRIhfLmntKHlMwU
Message-ID: <CAP_1ESepMWvu=JzXmC-tG49X7e_nmyrT_wBm8SDv0tYT2ZGB7A@mail.gmail.com>
Subject: Re: [PATCH RESEND 1/2] firmware: arm_scmi: sensors: Report a missing SENSOR_CONFIG_SET
To: Cristian Marussi <cristian.marussi@arm.com>
Cc: Sudeep Holla <sudeep.holla@kernel.org>, Guenter Roeck <linux@roeck-us.net>, 
	arm-scmi@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
	linux-hwmon@vger.kernel.org, linux-kernel@vger.kernel.org, 
	James Buck <jbuck2005+linux@gmail.com>, stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

(resent as plain-test for archive)

Hi Cristian,

On Wed, Dec 09, 2026 at 04:23 AM, Cristian Marussi wrote:
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.

Agreed, thanks for explaining.

> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?

Right. The firmware on my board (CIX Sky1, Orange Pi 6) reports version
1.0 of the sensor protocol, so a version check covers it. I have no
firmware that claims 2.0 or later without the command.

> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.

v2 uses 7b83c5f41088 ("firmware: arm_scmi: Add SCMI v3.0 sensor
configuration support").

> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.

Dropped in v2.

I will send v2 of this patch on its own, since Guenter has already
applied 2/2.

Thanks,
James

On Wed, Dec 9, 2026 at 4:23=E2=80=AFAM Cristian Marussi
<cristian.marussi@arm.com> wrote:
>
> On Tue, Dec 08, 2026 at 03:26:52PM -0500, James Buck via B4 Relay wrote:
> > From: James Buck <jbuck2005+linux@gmail.com>
> >
> > SENSOR_CONFIG_SET was added in version 2.0 of the SCMI sensor
>
> Hi,
>
> > protocol. Platforms that implement an older version of the protocol,
> > or leave the command out, still get the request from
> > scmi_sensor_config_set() and fail it with whatever error their
> > firmware picks. Callers cannot tell that apart from a real failure to
> > configure a sensor.
>
> Indeed nobody checked if the command was supported on all version when
> this behavior was introduced, thanks, good catch...
>
> ...BUT if the protocol version is newer, since ths command is MANDATORY,
> 'leaving out' this command is not an option for the FW, i.e. the FW is
> out of spec if Version > 0x20000 and SENSOR_COFNIG_SET is missing,
> and this should be flagged and not simply workarounded silently, because
> in this way you potentially hide a FW problem.
>
> >
> > That matters since scmi-hwmon started to enable every sensor with
> > SENSOR_CONFIG_SET at probe and to drop the ones where that fails: on
> > such a platform it now drops all of them.
> >
> > Ask the platform once, with PROTOCOL_MESSAGE_ATTRIBUTES, whether it
> > implements SENSOR_CONFIG_SET, and return -EOPNOTSUPP from
> > scmi_sensor_config_set() without sending anything when it does not.
>
> IOW while this fix certainly works, I think is the wrong one: you should
> return -EOPNOTSUPP based on the detected FW version, NOT by checking
> PROTOCOL_MESSAGE_ATTRIBUTES.
>
> If by any chance then someone reports that their FW is indeed failing
> anyway because is out-of-spec, an ad-hoc quirk could be needed, but this
> is not your case as of now right ?
>
> >
> > Fixes: 72804d1631b3 ("hwmon: (scmi) Enable sensors to assure they can b=
e read")
>
> ... this is the wrong Fixes tag since it refers to the SCMI HWON driver, =
not to
> the SCMI Sensor protocol that you are patching here.
>
> > Cc: stable@vger.kernel.org
> > Signed-off-by: James Buck <jbuck2005+linux@gmail.com>
> > ---
> >  drivers/firmware/arm_scmi/sensors.c | 12 ++++++++++++
> >  include/linux/scmi_protocol.h       |  3 ++-
> >  2 files changed, 14 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/firmware/arm_scmi/sensors.c b/drivers/firmware/arm=
_scmi/sensors.c
> > index 8cc78393c..6ff377e35 100644
> > --- a/drivers/firmware/arm_scmi/sensors.c
> > +++ b/drivers/firmware/arm_scmi/sensors.c
> > @@ -216,6 +216,7 @@ struct scmi_sensor_update_notify_payld {
> >  struct sensors_info {
> >       bool notify_trip_point_cmd;
> >       bool notify_continuos_update_cmd;
> > +     bool config_set_cmd;
> >       int num_sensors;
> >       int max_requests;
> >       u64 reg_addr;
> > @@ -809,6 +810,9 @@ static int scmi_sensor_config_set(const struct scmi=
_protocol_handle *ph,
> >       if (sensor_id >=3D si->num_sensors)
> >               return -EINVAL;
> >
> > +     if (!si->config_set_cmd)
> > +             return -EOPNOTSUPP;
> > +
>
> Use ph->version as said above to return
>
> >       ret =3D ph->xops->xfer_get_init(ph, SENSOR_CONFIG_SET,
> >                                     sizeof(*msg), 0, &t);
> >       if (ret)
> > @@ -1164,6 +1168,14 @@ static int scmi_sensors_protocol_init(const stru=
ct scmi_protocol_handle *ph)
> >       ret =3D scmi_sensor_attributes_get(ph, sinfo);
> >       if (ret)
> >               return ret;
> > +
> > +     /*
> > +      * SENSOR_CONFIG_SET only exists from version 2.0 of the protocol=
,
> > +      * so ask the platform whether it implements it.
> > +      */
> > +     sinfo->config_set_cmd =3D
> > +             !ph->hops->protocol_msg_check(ph, SENSOR_CONFIG_SET, NULL=
);
> > +
>
> ...so this is not needed.
>
> >       sinfo->sensors =3D devm_kzalloc_objs(ph->dev, *sinfo->sensors,
> >                                          sinfo->num_sensors);
> >       if (!sinfo->sensors)
> > diff --git a/include/linux/scmi_protocol.h b/include/linux/scmi_protoco=
l.h
> > index 3f7cc35eb..c64803863 100644
> > --- a/include/linux/scmi_protocol.h
> > +++ b/include/linux/scmi_protocol.h
> > @@ -510,7 +510,8 @@ enum scmi_sensor_class {
> >   *                        supports it and if the @reading array size o=
f
> >   *                        @count entry equals the sensor num_axis
> >   * @config_get: Get sensor current configuration
> > - * @config_set: Set sensor current configuration
> > + * @config_set: Set sensor current configuration; returns -EOPNOTSUPP =
if the
> > + *           platform does not implement SENSOR_CONFIG_SET
>
> Not sure that this is needed, the error is self-explaining and all of
> these ops usually can fail.
>
> Thanks,
> Cristian
>
