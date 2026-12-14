Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E80CE606A327
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:38:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IxNCOYH2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 59BDA10EBE8;
	Mon, 14 Dec 2026 17:38:09 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50B6910F8F2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 17:38:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5FC7760D6E;
 Mon, 14 Dec 2026 17:38:02 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0274E1F01564;
 Mon, 14 Dec 2026 17:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797269882;
 bh=O2xQBGpOJMOVaYmxt0o7Ks+qXJNm73m+lOncJEmAGAs=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=IxNCOYH2D4G5TPuNEBEr+xfZf7lbrN8rFt3G3yyPmVFl26PB3v6CqJ+NWqXKhhkjY
 7GxUVBRHlqbtRorxtUcKkjUY+ogSMuxOIkHt8KIdEl0eDPN4o41HpcWjUgWBv2tfjD
 7lM0/EMgWBtZEFDfJY0Vk1WNu1bf9kG+lMqWBKq5g+8dyJwqV313YCW4EFb9zG5Exi
 8wiiwqqKF/Ls9yXTV92Wi7w0Iaz2NChvIi+LKx3MGLcZ/lPTrw3LSP0WbKoWJwAjIE
 Y5ltFkP2V1YXHlcVOfmqJpmg6/BoXKY66LmnvfmSogqIhGq3uNTf88u1Cvu0I/HpOg
 IYR7WPBFxO5DQ==
Message-ID: <sashiko-outbox-269174@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 1/2] drm/nouveau/volt/gk104: add opt-in GPIO VID
 quirk for PWM-flagged tables
To: "Gustavo Camillo" <gustavo.c.assis@deverity.com.br>
Cc: dri-devel@lists.freedesktop.org
In-Reply-To: <20261214044510.30328-2-gustavo.c.assis@deverity.com.br>
References: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
 <20261214044510.30328-2-gustavo.c.assis@deverity.com.br>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 14 Dec 2026 17:38:01 +0000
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 7 potential
issues to consider:
- [Medium] drm/nouveau: unverified unscoped NvVoltGpioQuirk and flawed
  max_vid cap
- [Medium] drm/nouveau: gk104_volt_gpio_quirk() accepts 0 uV, duplicate
  VID, short hdr
- [Medium] drm/nouveau: gk104_volt_gpio_quirk() leaves min_uv/max_uv
  corrupt on -ENODEV
- [Medium] drm/nouveau: gk104_volt_gpio_quirk() runs before
  nvkm_voltgpio_init() pruning
- [Medium] drm/nouveau: non-atomic VID GPIO writes violate gk104 max_vid
  safety cap
- [Medium] drm/nouveau: gk104_volt_gpio_quirk() unscoped pwm_freq and
  voltage misdecode
- [Low] drm/nouveau: duplicated v0x50 VBIOS parsing in
  gk104_volt_gpio_quirk()
--

commit 678e44525ac5709e0926da79099d6632bdb90f55
Author: Gustavo Camillo <gustavo.c.assis@deverity.com.br>

drm/nouveau/volt/gk104: add opt-in GPIO VID quirk for PWM-flagged tables

This commit adds an opt-in nouveau.config=3DNvVoltGpioQuirk=3D<max VID>
option in gk104_volt_new() to parse PWM-flagged v0x50 voltage tables as
GPIO VID entries when no VID_PWM GPIO is present.

> diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c b/drivers/g=
pu/drm/nouveau/nvkm/subdev/volt/gk104.c
> index 7bc264fb753b8..2dfb6568655d7 100644
> --- a/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c
> +++ b/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c

[ ... ]

> @@ -94,6 +95,67 @@ gk104_volt_pwm =3D {

[ ... ]

> + * VIDs above <max VID> are not added, so they are never driven.
> + */

[Severity: Medium]
Can non-atomic GPIO writes still latch VIDs above max_vid onto the
regulator pins?

nvkm_voltgpio_set() drives VID GPIOs one bit at a time from LSB to MSB,
and gf119_gpio_drive() triggers the global GPIO update strobe (0x00d604
bit 0) after every pin write.  Transitioning from VID 4 (0b100) to VID 3
(0b011) with NvVoltGpioQuirk=3D4 therefore latches 0b101 (VID 5) and 0b111
(VID 7) onto the hardware before bit 2 is cleared.

[ ... ]

> +	data =3D nvbios_volt_table(bios, &ver, &hdr, &cnt, &len);
> +	if (!data || ver !=3D 0x50 || len < 4)
> +		return -ENODEV;
> +
> +	vidmask =3D nvbios_rd08(bios, data + 0x06);
> +	if (!vidmask)
> +		return -ENODEV;
> +
> +	volt->vid_nr =3D 0;
> +	volt->min_uv =3D U32_MAX;
> +	volt->max_uv =3D 0;
> +
> +	for (i =3D 0; i < cnt && volt->vid_nr < ARRAY_SIZE(volt->vid); i++) {
> +		entry =3D nvbios_rd32(bios, data + hdr + i * len);
> +		vid =3D (entry >> 23) & 0xff;
> +		uv =3D ((entry >> 8) & 0xff) * 12500;

[Severity: Medium]
On a standard PWM-flagged v0x50 voltage table without a VID_PWM GPIO,
does this misread pwm_freq and entry voltages?

In nvbios_volt_parse(), header offsets 0x05..0x08 hold pwm_freq when the
PWM flag is set, so reading offset 0x06 as vidmask collides with byte 1
of pwm_freq.  Standard v0x50 entries also encode microvolts in bits 20:0
in nvbios_volt_entry_parse(), so ((entry >> 8) & 0xff) * 12500 decodes
850000 uV (0x0cf850) as 3100000 uV.

Without PCI device/subsystem scoping or checks against unused bits and
bios.min/bios.max, enabling the quirk on another GK104..GM206 board can
inflate volt->max_uv and select a wrong VID.

[ ... ]

> +		volt->vid[volt->vid_nr].vid =3D vid;
> +		volt->vid[volt->vid_nr].uv =3D uv;
> +		volt->vid_nr++;
> +		volt->min_uv =3D min(volt->min_uv, uv);
> +		volt->max_uv =3D max(volt->max_uv, uv);
> +		nvkm_info(subdev, "gpio quirk: VID %d =3D %duv\n", vid, uv);
> +	}

[Severity: Medium]
Should gk104_volt_gpio_quirk() reject short headers, zero-voltage
entries, and duplicate VIDs?

nvbios_rd32() returns 0x00000000 on out-of-bounds reads, which decodes
to {vid =3D 0, uv =3D 0} and passes both filters for any max_vid >=3D 0.  T=
hat
defeats the empty-table check, sets volt->min_uv to 0 (causing
hwmon_in_min to return -ENODEV), and makes nvkm_volt_get() return 0 for
VID 0 so nvkm_volt_set_id() refuses to lower voltage.

The header size hdr is also not checked against 7 before reading
data + 0x06, and duplicate VID entries let nvkm_volt_get() (first match)
disagree with nvkm_volt_set() (best-fit match).

> +
> +	if (!volt->vid_nr)
> +		return -ENODEV;

[Severity: Medium]
Does this error return leave volt->min_uv set to U32_MAX and
volt->max_uv set to 0?

If no entry matches (for example NvVoltGpioQuirk=3D0 on a table without
VID 0), gk104_volt_new() falls back and succeeds with the overwritten
sentinel values instead of the bounds populated by
nvkm_volt_parse_bios().  nouveau_in_read() then reports in0_min as
4294967 mV and in0_max as -ENODEV.  Computing min_uv and max_uv in local
variables and committing them only when volt->vid_nr > 0 would avoid
this.

[ ... ]

> @@ -124,9 +186,17 @@ gk104_volt_new(struct nvkm_device *device, enum nvkm=
_subdev_type type, int inst,
>  	 * did not find the right GPIO for it.
>  	 */
>  	if (bios.type =3D=3D NVBIOS_VOLT_PWM && volt_func !=3D &gk104_volt_pwm)=
 {
> -		nvkm_error(&volt->base.subdev,
> -			   "Type mismatch between the voltage table type and "
> -			   "the GPIO table. Fallback to GPIO mode.\n");
> +		long max_vid =3D nvkm_longopt(device->cfgopt, "NvVoltGpioQuirk", -1);

[Severity: Medium]
Should an unconfirmed voltage-decoding hypothesis be exposed as an
unscoped nouveau.config option across all GK104..GM206 chipsets instead
of a verified VBIOS fix or PCI subsystem quirk?

If the guessed 12.5 mV scaling is wrong, driving regulator GPIOs risks
overvolting or undervolting the GPU, and the hwmon in0 readings cited in
the commit message only echo volt->vid[].uv via nvkm_volt_get() rather
than measuring physical rail voltage.

Filtering entries by vid > max_vid also assumes VIDs increase
monotonically with voltage and causes nvkm_volt_get() to return -EINVAL
whenever the GPU is at a VID above max_vid, breaking hwmon in0_input and
the previous-voltage check in nvkm_volt_set_id().

> +
> +		if (max_vid >=3D 0 && !gk104_volt_gpio_quirk(&volt->base, max_vid)) {
> +			nvkm_warn(&volt->base.subdev,
> +				  "PWM voltage table without VID_PWM GPIO: using EXPERIMENTAL GPIO V=
ID quirk (max VID %ld, %duv..%duv)\n",
> +				  max_vid,
> +				  volt->base.min_uv, volt->base.max_uv);

[Severity: Low]
Why does gk104_volt_gpio_quirk() read raw v0x50 VBIOS offsets inside
subdev/volt/gk104.c after nvkm_volt_ctor() has already run?

VBIOS voltage table parsing otherwise lives in subdev/bios/volt.c.
Running the quirk after nvkm_volt_ctor() means nvkm_volt_parse_bios()
still parses the table as PWM, logs bogus PWM min/max microvolts, and
skips the standard VID debug listing before the quirk overwrites those
fields.

[ ... ]

>  	if (volt_func =3D=3D &gk104_volt_gpio) {

[Severity: Medium]
Does running gk104_volt_gpio_quirk() before nvkm_voltgpio_init() leave
un-drivable entries in volt->vid[]?

nvkm_voltgpio_init() clears bits without a DCB_GPIO_VID* pin from
volt->vid_mask, but does not prune volt->vid[] or fail if volt->vid_mask
becomes 0.  nvkm_voltgpio_set() then silently writes a truncated VID (or
no GPIOs at all) and returns 0, letting nvkm_cstate_prog() raise clocks
on an undervolted GPU core.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261214044510.3032=
8-1-gustavo.c.assis@deverity.com.br?part=3D1
