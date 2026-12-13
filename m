Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48F18606A689
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 10:16:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WPOs62yU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AFAE510E506;
	Sun, 13 Dec 2026 10:16:28 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20EE010E506
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 10:16:22 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 99A1E60EEB;
 Sun, 13 Dec 2026 10:16:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C06321F01562;
 Sun, 13 Dec 2026 10:16:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797156981;
 bh=/N/SmnP5DlMYRu9G4TRx6d+04swT/ifLg1M+nmBjUHk=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=WPOs62yUglRuwLT4QEzERlk4oXsGFnMjSnEgP3Gh165DGv31z9DU47uquBhP6ds03
 KiF4dusZtq9ZSRJAYkT10hA02i4sh3FY53SefuI4/+yKcw8HuGIfinR0LqmzNfKN34
 y0NuqPYPIciPjzwzuexAyGvhU/CtXxM19Dst6Q2JOuTvTyDkhkTyWHomc7e7+gMfvR
 nyHkD7eRMDCZ1lN+bA1CNbVshfePb7yWuZkk2KNqDEERylHNi5XIP6F6WCT93YnWhS
 jNoSS4kNV5v3dOx5B6Pvhll2gJhfrZ4u5MOh3gqEAaJgip+f/TIIGwk8F6ntewF+fc
 ddlO+lbapU4xQ==
Message-ID: <sashiko-outbox-266621@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 04/22] pmdomain: amlogic: t7: power the HDMI
 transmitter memories with their domain
To: "Lucas Tanure" <tanure@linux.com>
Cc: linux-amlogic@lists.infradead.org, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, dri-devel@lists.freedesktop.org,
 mfd@lists.linux.dev, linux-phy@lists.infradead.org, robh@kernel.org,
 conor+dt@kernel.org, neil.armstrong@linaro.org, vkoul@kernel.org,
 olteanv@gmail.com, lee@kernel.org
In-Reply-To: <20261213100421.907799-5-tanure@linux.com>
References: <20261213100421.907799-1-tanure@linux.com>
 <20261213100421.907799-5-tanure@linux.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Sun, 13 Dec 2026 10:16:20 +0000
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 3 potential
issues to consider:
- [Medium] pmdomain: amlogic: missing write flush and settling delay for
  T7 MEM_PD11
- [Medium] pmdomain: amlogic: unsynchronized EL1/EL3 RMW race on
  T7_PWRCTRL_MEM_PD11
- [Low] pmdomain: amlogic: missing power-off rollback in
  meson_secure_pwrc_on()
--

commit d45d80b0fc29ed0d636d93dfde838d4648a04756
Author: Lucas Tanure <tanure@linux.com>

pmdomain: amlogic: t7: power the HDMI transmitter memories with their domain

This commit adds optional regmap-based memory power control to the Amlogic
secure power domain driver and wires up the HDMI transmitter memory
power-down bits for the T7 VPU_HDMI domain.

> diff --git a/drivers/pmdomain/amlogic/meson-secure-pwrc.c b/drivers/pmdom=
ain/amlogic/meson-secure-pwrc.c
> index 53e3fa10328ef..e26c6e64235b6 100644
> --- a/drivers/pmdomain/amlogic/meson-secure-pwrc.c
> +++ b/drivers/pmdomain/amlogic/meson-secure-pwrc.c

[ ... ]

> @@ -65,15 +76,32 @@ static bool pwrc_secure_is_off(struct meson_secure_pw=
rc_domain *pwrc_domain)
>  	return is_off;
>  }
> =20
> +/* Power the memories of a domain up or down, if it has any. */
> +static int meson_secure_pwrc_mem_power(struct meson_secure_pwrc_domain *=
pwrc_domain,
> +				       bool on)
> +{
> +	const struct meson_secure_pwrc_mem_pd *mem_pd =3D pwrc_domain->mem_pd;
> +	struct regmap *pwrctrl =3D pwrc_domain->pwrc->pwrctrl;
> +
> +	if (!mem_pd || !pwrctrl)
> +		return 0;
> +
> +	return regmap_update_bits(pwrctrl, mem_pd->reg, mem_pd->mask, on ? 0 : =
mem_pd->mask);
> +}

[Severity: Medium]
Does meson_secure_pwrc_mem_power() need a readback and settling delay after
updating T7_PWRCTRL_MEM_PD11?

On arm64, writel() is a posted MMIO write without a completion barrier.
After regmap_update_bits(), meson_secure_pwrc_on() returns immediately to
consumers and meson_secure_pwrc_off() enters EL3 via SM_A1_PWRC_SET before
the write lands or SRAM power switches settle, risking corruption or a hang.

The sibling driver in drivers/pmdomain/amlogic/meson-ee-pwrc.c waits
udelay(20) after updating memory power-down registers in both
meson_ee_pwrc_on() and meson_ee_pwrc_off().  Flushing the write with a
readback and adding a settling delay here would avoid the window.

[ ... ]

> @@ -82,17 +110,16 @@ static int meson_secure_pwrc_on(struct generic_pm_do=
main *domain)
>  {
> -	int ret =3D 0;
>  	struct meson_secure_pwrc_domain *pwrc_domain =3D
>  		container_of(domain, struct meson_secure_pwrc_domain, base);
> =20
>  	if (meson_sm_call(pwrc_domain->pwrc->fw, SM_A1_PWRC_SET, NULL,
>  			  pwrc_domain->index, PWRC_ON, 0, 0, 0) < 0) {
>  		pr_err("failed to set power domain on\n");
> -		ret =3D -EINVAL;
> +		return -EINVAL;
>  	}
> =20
> -	return ret;
> +	return meson_secure_pwrc_mem_power(pwrc_domain, true);
>  }

[Severity: Low]
Should meson_secure_pwrc_on() roll back SM_A1_PWRC_SET with PWRC_OFF if
meson_secure_pwrc_mem_power() fails?

If regmap_update_bits() fails (for example -EIO on an undersized syscon
range), genpd_power_on() leaves genpd->status as GENPD_STATE_OFF and skips
power_off on the failed domain.  The hardware domain then stays on in
firmware while genpd tracks it as off, unlike meson_secure_pwrc_off().

[ ... ]

> @@ -329,6 +356,24 @@ static const struct meson_secure_pwrc_domain_desc s7=
d_pwrc_domains[] =3D {
>  	SEC_PD(S7D_DDR,		GENPD_FLAG_ALWAYS_ON),
>  };
> =20
> +#define SEC_PD_MEM(__name, __flag, __mem_pd)	\
> +[PWRC_##__name##_ID] =3D				\
> +{						\
> +	.name =3D #__name,			\
> +	.index =3D PWRC_##__name##_ID,		\
> +	.is_off =3D pwrc_secure_is_off,		\
> +	.flags =3D __flag,			\
> +	.parent =3D PWRC_NO_PARENT,		\
> +	.mem_pd =3D __mem_pd,			\
> +}
> +
> +#define T7_PWRCTRL_MEM_PD11		0x6c
> +
> +static const struct meson_secure_pwrc_mem_pd t7_vpu_hdmi_mem_pd =3D {
> +	.reg =3D T7_PWRCTRL_MEM_PD11,
> +	.mask =3D GENMASK(15, 8),
> +};

[Severity: Medium]
Can regmap_update_bits() on T7_PWRCTRL_MEM_PD11 race with concurrent
SM_A1_PWRC_SET calls in EL3 for other T7 power domains?

t7_vpu_hdmi_mem_pd only updates bits 15:8 of the 32-bit register, and
regmap_update_bits() only holds the EL1 regmap lock.  Each T7 domain has
its own genpd lock and meson_sm_call() has no internal lock, so another
domain can enter EL3 concurrently:

CPU0 (T7_VPU_HDMI)                  CPU1 (other T7 domain)
meson_secure_pwrc_on()              meson_secure_pwrc_on()
  meson_secure_pwrc_mem_power()
    regmap_update_bits()
      read T7_PWRCTRL_MEM_PD11
                                      meson_sm_call(SM_A1_PWRC_SET)
                                        [EL3] RMW T7_PWRCTRL_MEM_PD11
      write T7_PWRCTRL_MEM_PD11         <-- clobbers EL3 update

If EL3 modifies any of the other 24 bits of T7_PWRCTRL_MEM_PD11 during
SM_A1_PWRC_SET, the interleaved read-modify-write can silently drop updates
for HDMI or the other domain.  A shared lock in struct meson_secure_pwrc
around meson_secure_pwrc_mem_power() and SM_A1_PWRC_SET would prevent this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213100421.9077=
99-1-tanure@linux.com?part=3D4
