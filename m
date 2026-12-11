Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B7F5606A689
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 06:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJGJkAaX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 80E9D10E399;
	Fri, 11 Dec 2026 06:19:31 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B21F910E8BC
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 06:19:24 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 045C1614B7;
 Fri, 11 Dec 2026 06:19:24 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 73A141F00A04;
 Fri, 11 Dec 2026 06:19:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796969963;
 bh=giARobR9PDky+T55PLjES5FTqXrxMn/c8J+kwfp4Tp4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=bJGJkAaXl2v5PvsVqAWAd5CevvwS2qDDDXkNgLaB3wTTLSspWvITxbMBVEbudj251
 Vmqu7U63BvWOCSIfo2UWNGtzxW3CMoWxEKd/oTJrVb+t5y/0SYD2rmllQHvmFUiRVe
 yQ+iNXZw/XQfaVazWcz2Aix62q/nLzVVolr3DMJmTFolMHnRFxy69tBS5TiPAOUljK
 3pVZaDOO2REpDLQcecnXYQnAPyraSKJ3zJwNaXb4k+CL4S1CYciEZk9CH/5rQSZHbn
 csKm1tznEFvwSR/4tVo6n+SJGFhgw35dyABPQtIpK1X5eOpvnyj0akqSVvDL73RQzM
 62qNCAWr05jJA==
Message-ID: <sashiko-outbox-262661@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 1/2] HID: picolcd: Move output requests out of
 spinlocked sections
To: "Aveline Noir" <jm5905938@gmail.com>
Cc: dri-devel@lists.freedesktop.org, linux-input@vger.kernel.org,
 linux-rt-devel@lists.linux.dev, dmitry.torokhov@gmail.com,
 linux-kernel@vger.kernel.org
In-Reply-To: <20261211-hid-picolcd-locking-v3-1-c86b731a50df@gmail.com>
References: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
 <20261211-hid-picolcd-locking-v3-1-c86b731a50df@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 06:19:23 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Low] HID: picolcd: unpaired READ_ONCE() races with unmarked
  status/led_state writes
- [Low] HID: picolcd: report_mutex declaration omitted due to stray
  wiimote hunk
--

commit 8288fe91095f3b03671436ac631d9b2381375955
Author: Aveline Noir <jm5905938@gmail.com>

HID: picolcd: Move output requests out of spinlocked sections

This commit introduces a separate report_mutex to serialize PicoLCD output
report updates and hid_hw_request() calls outside spinlocked sections,
switches LEDs to brightness_set_blocking, and moves picolcd_fb_reset() out
of fbdata->lock.

> diff --git a/drivers/hid/hid-picolcd_backlight.c b/drivers/hid/hid-picolc=
d_backlight.c
> index 4b43b64537a33..9fe27437d26f9 100644
> --- a/drivers/hid/hid-picolcd_backlight.c
> +++ b/drivers/hid/hid-picolcd_backlight.c
> @@ -23,19 +23,18 @@ static int picolcd_set_brightness(struct backlight_de=
vice *bdev)
>  {
>  	struct picolcd_data *data =3D bl_get_data(bdev);
>  	struct hid_report *report =3D picolcd_out_report(REPORT_BRIGHTNESS, dat=
a->hdev);
> -	unsigned long flags;
> =20
>  	if (!report || report->maxfield !=3D 1 || report->field[0]->report_coun=
t !=3D 1)
>  		return -ENODEV;
> =20
> +	mutex_lock(&data->report_mutex);
>  	data->lcd_brightness =3D bdev->props.brightness & 0x0ff;
>  	data->lcd_power      =3D bdev->props.power;
> -	spin_lock_irqsave(&data->lock, flags);
>  	hid_set_field(report->field[0], 0,
>  		      data->lcd_power =3D=3D BACKLIGHT_POWER_ON ? data->lcd_brightness=
 : 0);
> -	if (!(data->status & PICOLCD_FAILED))
> +	if (!(READ_ONCE(data->status) & PICOLCD_FAILED))
>  		hid_hw_request(data->hdev, report, HID_REQ_SET_REPORT);
> -	spin_unlock_irqrestore(&data->lock, flags);
> +	mutex_unlock(&data->report_mutex);
>  	return 0;
>  }

[Severity: Low]
Can READ_ONCE(data->status) here race with unmarked compound writes under
KCSAN?

Dropping data->lock in the output paths (and adding the lockless check in
picolcd_send_and_wait()) leaves READ_ONCE(data->status) racing with plain
|=3D and &=3D updates in picolcd_cir_open(), picolcd_cir_close(),
picolcd_remove(), and picolcd_reset().

The same pattern appears in drivers/hid/hid-picolcd_leds.c, where
picolcd_led_get_brightness() reads READ_ONCE(data->led_state) without
data->report_mutex while picolcd_led_set_brightness() updates it with
plain |=3D and &=3D.

KCSAN flags compound read-modify-writes as data races even with
CONFIG_KCSAN_ASSUME_PLAIN_WRITES_ATOMIC, so concurrent CIR open/close or
LED sysfs reads will trigger KCSAN warnings unless those writers use
WRITE_ONCE() (or atomic bitops for data->status).

> diff --git a/drivers/hid/hid-picolcd_core.c b/drivers/hid/hid-picolcd_cor=
e.c
> index d73e97c8b853e..9d6bf75aba3d4 100644
> --- a/drivers/hid/hid-picolcd_core.c
> +++ b/drivers/hid/hid-picolcd_core.c

[ ... ]

> @@ -537,6 +547,7 @@ static int picolcd_probe(struct hid_device *hdev,
> =20
>  	spin_lock_init(&data->lock);
>  	mutex_init(&data->mutex);
> +	mutex_init(&data->report_mutex);
>  	data->hdev =3D hdev;
>  	data->opmode_delay =3D 5000;
>  	if (hdev->product =3D=3D USB_DEVICE_ID_PICOLCD_BOOTLOADER)

[Severity: Low]
Where is report_mutex declared in struct picolcd_data?

This patch uses data->report_mutex across five files without touching
drivers/hid/hid-picolcd.h.  It only builds on mainline because
report_mutex was accidentally added there by unrelated commit
7e1b58bd6d36 ("HID: wiimote: initialise rumble_worker once per device").

Since this patch carries Fixes: d881427253da ("HID: use hid_hw_request()
instead of direct call to usbhid"), backporting it to a stable tree
without that stray hunk will fail to compile.

Removing the stray field in a preceding cleanup patch and declaring
report_mutex here would keep this fix self-contained.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261211-hid-picolc=
d-locking-v3-0-c86b731a50df@gmail.com?part=3D1
