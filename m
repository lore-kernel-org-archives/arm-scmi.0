Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796076145;
	b=a9L4zNA/EPHUeSTeavBcDJtPBAjIyt3tPGxrGAQu0td3xgBzEDAtliYwWrZMc1EPitSs
	 F83262y+Kad7/KV1sCtRnBh1a9/leB6EMGdo+gzkjFwS4vhWOcyInklMyKL1r5dMHshrM
	 nt+i/Esw2BBCEtEG1QoA3YyoijDfhMJexqXZnSxCaXCbMXeKjHYf7z1E1/vjpGPij2iIZ
	 cT2MWZGuiWdRyv37RvJ+//Lw1cc1NQF9Z1o8Z2mlgDHGjp1zkeVdjewiDW8xyJZoMFY4C
	 0o1uQZGjRNTfk1Ul2+I1lshiiy+7aFs5eXzMS4BGZKTIYiqepA8xndnFxYH6FJ73u4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796076145;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=;
	b=0mJ0pX08WaJNPyn/otQ0RZD32tiKxj4ZEcBRu3bZBLVCa4hZc63unDn6djzP39DspC5H
	 ka9mERMcEh55hBx4ZdShbtcr7njkN320tSYrwCmt0md8yOHMUs5CxrMNyJ7ppaHfyaw0q
	 XRo1nstoST4RVbVXmj0EBtzCKLAU58QBvb+x882CRC0hsqfi55612b2Ckzdhh82nbAdhX
	 VKi8wVu1ozMMLce4fsmjH3meszGeDAGkFhZtBsCaILX39sw+TQgt+JFAimsO05wLfHlKS
	 rSOCL2y8sEfrbzb7C37G0L8r6M7ZnRNBmLDOLBmlXnTjUtLHHrwGtM+aNg+VATZXfHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs2QH8Xq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B04E2606A329
	for <arm-scmi@vger.kernel.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gs2QH8Xq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 56EFE1F00931
	for <arm-scmi@vger.kernel.org>; Mon, 30 Nov 2026 22:02:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796076145;
	bh=9tDjbMb/bfdjcwJjMZFbNsBNxygkSMe4hLF66c5leBI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=gs2QH8XqTD0TZwm1IHqj4un6OyZ0bSsMbsBsvvaisNtl9akntJiUFyHYyAzXvCtGZ
	 PhZR0CMf2FRVHDLrYxLGnI52UfPSdrxTWJ1z2zXaDWm3abKPZlwjKKbbCQ/SB71RlO
	 RvuO3MMkE/Jemi9TbJ083RCK2RAgbOSEo1fKLtJbVxdt8IWqE1mqmArfkeczJkBZFd
	 DWIeqFVYQtUl7Gn9hI1uvZDoNij6R8QRIQwKPRX7sVPiufoC8CthioqcEEgGl2cyiN
	 YpQFNErkg95gYdxLpZpxtip6dESd3ENGS/bQjrAH/5xTJ4WDoMMMH+Kcc66xB22+RE
	 XzYzvDSXAbJ4Q==
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5bcdae234ecso6625434e87.3
        for <arm-scmi@vger.kernel.org>; Mon, 30 Nov 2026 14:02:25 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFnYqIunac9dRArMRVkXFtXzFqw5nho0VgK+PVTzW3v9Y0jXNB0gCDTD+gAoYqm5Ot1grrIq5n1hQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9d9jHhjgEuoxXljpQl/TZiVv0bfrzT94McDNhpuiys/L85MBp6
	UXiIvezGg6GRPIy9xW7bY9TylF+YOUvkYVM0otOIVPNtX9xuKiyHL4ULRwFH/Qq4S11oJ7nmde2
	b/D9368FND1RIBbZM/PAMsEWTS//w1NE=
X-Received: by 2002:a05:6512:23a4:b0:5c1:ac31:b0fb with SMTP id
 2adb3069b0e04-5c1bc686702mr10210834e87.2.1796076144108; Mon, 30 Nov 2026
 14:02:24 -0800 (PST)
X-Mailing-List: arm-scmi@vger.kernel.org
List-Id: <arm-scmi.vger.kernel.org>
List-Post: <mailto:arm-scmi@vger.kernel.org>
List-Help: <mailto:arm-scmi+help@vger.kernel.org>
List-Subscribe: <mailto:arm-scmi+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:arm-scmi+unsubscribe@vger.kernel.org>
List-Owner: <mailto:arm-scmi+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261123-clegoffic-pinctrl-scmi-gpio-v3-0-d61f039be008@baylibre.com>
 <CAD++jL=GRrzWy9p43FqK4WXDiTVpP_0n8sxj698csiCaA6mJ+g@mail.gmail.com> <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
In-Reply-To: <20261126-maroon-bettong-of-energy-455a9b@sudeepholla>
From: Linus Walleij <linusw@kernel.org>
Date: Mon, 30 Nov 2026 23:02:12 +0100
X-Gmail-Original-Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
X-Gm-Features: Aa3M54q2MrUWK7oMlkGfpUBBo04gro8ddGDx1DXvyC8mH-NPEthnLSsvcbwK8XI
Message-ID: <CAD++jLmprmY66-AcAXHEn5_6i4ah_LCqRQ16NiznE5pfFhrFng@mail.gmail.com>
Subject: Re: [PATCH v3 00/10] pinctrl: scmi: fixes and GPIO function support
To: Sudeep Holla <sudeep.holla@kernel.org>
Cc: =?UTF-8?Q?Cl=C3=A9ment_Le_Goffic?= <clegoffic@baylibre.com>, 
	Cristian Marussi <cristian.marussi@arm.com>, Peng Fan <peng.fan@nxp.com>, 
	Oleksii Moisieiev <oleksii_moisieiev@epam.com>, Andy Shevchenko <andy@kernel.org>, 
	Dhruva Gole <d-gole@ti.com>, Bartosz Golaszewski <brgl@kernel.org>, arm-scmi@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-gpio@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Geert Uytterhoeven <geert@linux-m68k.org>, 
	Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:03=E2=80=AFPM Sudeep Holla <sudeep.holla@kernel.o=
rg> wrote:
> On Wed, Nov 25, 2026 at 07:52:31PM +0100, Linus Walleij wrote:
> > Hi Cl=C3=A9ment,
> >
> > On Mon, Nov 23, 2026 at 4:21=E2=80=AFPM Cl=C3=A9ment Le Goffic
> > <clegoffic@baylibre.com> wrote:
> >
> >
> > > Cl=C3=A9ment Le Goffic (10):
> > >       pinctrl: scmi: report an off setting as not set
> > >       pinctrl: scmi: refuse an inexact drive strength in milliamperes
> >
> > I applied these two as fixes, waiting for someone else to pick
> > the firmware patches (or ACK them).
> >
>
> I have moved the all Arm generic firmware drivers under drivers/firmware/=
arm
> (as you can see in -next). I can pick up 3,4 and 9. If 10 is the only
> dependent change:
>
> 1. Can it wait for v7.6 ?
>    or
> 2. Would be prefer to have a branch with the code moved shared as baselin=
e ?
>    (so that you can take all the changes together for v7.5)

(2) is easiest, we usually call it an immutable branch.
If you make a branch based on v7.4-rc1 and apply these patches
on it, then merge it into your firmware branch for-next/soc and offer that
immutable branch to me so I can pull it in too, that'd be great.

This way both our trees have all the prerequisite patches with
exactly the same commit IDs.

Yours,
Linus Walleij
