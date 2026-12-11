Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A2637606A31D
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:59:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fnnM7aJS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 123F510E1EF;
	Fri, 11 Dec 2026 05:59:30 +0000 (UTC)
Received: from mail-pj2-f10.google.com (mail-pj2-f10.google.com
 [74.125.227.138])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 245D110E1EF
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:59:24 +0000 (UTC)
Received: by mail-pj2-f10.google.com with SMTP id
 d9443c01a7336-2effa00323fso985135ad.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:59:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796968764; x=1797573564; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EkPWzbB1NugWz6ZlNk0OZZinGwGVzLaRDiWKHTczv8A=;
 b=fnnM7aJSR36YjmNxcDoHmlSOu85NkF+BWo/Up6eZBX8KA4efbXFrZ3xoSv9mfhM3Co
 ZxovCtPJYYWWh8QQ/GNxqdhpQ/D5fu7giqCAvpkRy0otslpTWW9L1M24MB26UPTa9lBO
 9taLZutd/meRjnU4oVaJ0qnXiSoNtHSCzcSSCtAac8mleJiVjfA/70N7Poby3pSWug7s
 vZBgZbMtfKbY9UlUlWHrapW/lMPxWU+yEdCFnfZ8bID7jtVXnzc/cvb5H4EagYnf3/m7
 V3dJou/9KnpjvxbLnjaB9CfQNuA/J7kdAdbJZQ2IZjw9vCelZbvuIFrZ+an0pwqXKGNo
 Fjng==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796968764; x=1797573564;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EkPWzbB1NugWz6ZlNk0OZZinGwGVzLaRDiWKHTczv8A=;
 b=X+QUAiVoEMJnqnK33RViC+9CnCRVugKKDgjDe8wV+y/YZnGgGFuRT2w7Qjl5HOygmR
 K1heNQ+5hmlhUDdZTaWlTmKwvkSKol5IaEzGm1P4QjNA5bL4X+q39oqOLe22JfMRKEi9
 OgUjWzQeTuUUqHFHFHf5Q4HU9JhEzOgpPw2lhMp/2hEjIVKQAerFXXcLOe4feFAj8iLr
 dzR684iUuMa+0pVRM7tMoYV0RU37h0V/OvnTHORjc/n6CFvkY8afUmwpHEucOPmsoBcI
 JMnH66Ji8knm7zKXEZBCPXWJo2r5naXApxOLtd7Ig99MNXXMzSJ1+DYg8Tlqyu8IuvF9
 Ld4g==
X-Forwarded-Encrypted: i=1;
 AL+hErGokWhX52jcp77jOz8vze36mWSz8Wm1GTlj5jUk5fpZPJ498Pkc06Z0MYhO0p4iuHFP/8u0jKlQMXo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF/Cw8jOuTSUmlbqoICe00MDcNEGVpRlbYj43q2jHeyxq301hRA
 y34kHGMDoBOsmfFP9kO/fHnJJWLHjrUvM/Byr8SVdg5HEo5eZAL/7Z2i
X-Gm-Gg: AZFdTZebKLFonTLo5b7Ys+754LX5BoQAcX3s8Dopq2QAq7lRTuLdH/u3IvtyKuIhDvb
 me4eQ5ARfQ9FudOCPpMNIRL34rSjjJRkRQmNzEBnbzT4sLabSFKyGz+TDdvsLJ+Dvq/ftOXIK+7
 oRHguaMrT8XEWSOAYcqipIz0Ckuj4rwItN6nmNvcqevE48Q3dWi3wR+xAiYCC6K/NQyNYP09wf7
 OSwVp2th8OWKJccwBes0+jJ8ldv8QlSbuuPaR7JnWedRFtzePOzHHI5LwenJW0Bi7sqR+Bc9vY5
 goKmQK9EDE1WgXzTDhxGxN+V+vj2Oz1V57xvlHwQLKWDB/uUK/4cm/vmczC2MhipEILVxOUzP4t
 hM4tPRsEDgLC+Tz9+A/n1tuKfMxBHDdNH2YL00T/zmsseMuGvB5PCvbsqkESwVzn0L+Ll0wYw40
 yPaSPt4O04Ny7SOTRft++pHf6+loRk4tyD1ADhHn/uTUJY4mO4Q+KQhO1rvcSstJxkdda+DZJ8c
 3FLO4Gk4S/XcvP3n6gCUw+kCvoTeL7c/MCOS4bBzbxjweea3OGtrTPmhwyeI7clvZEYuPjEEz9U
 rJBnmkEgOAndMZDm+E99wMtglhSjrCBqKaXNbvYG0iCVP91iID8sw/v8Hclg/Tga3qHHlQQaxdv
 igUkJShwIRBjCSg1uoPFwlNaGjLp8+DeE5ckYr+tI6S5Tmwd4o5iJgcEazaCYwWc=
X-Received: by 2002:a17:903:380d:b0:2f0:4f8a:c166 with SMTP id
 d9443c01a7336-2f47bb13c5dmr13771095ad.56.1796968763472; 
 Thu, 10 Dec 2026 21:59:23 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au.
 [106.71.19.159]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.59.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 21:59:23 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 16:49:37 +1100
Subject: [PATCH v3 1/2] HID: picolcd: Move output requests out of
 spinlocked sections
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-Id: <20261211-hid-picolcd-locking-v3-1-c86b731a50df@gmail.com>
References: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
In-Reply-To: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
To: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>
Cc: Sebastian Andrzej Siewior <bigeasy@linutronix.de>, 
 =?utf-8?q?Bruno_Pr=C3=A9mont?= <bonbons@linux-vserver.org>, 
 Clark Williams <clrkwllms@kernel.org>, Helge Deller <deller@gmx.de>, 
 dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-rt-devel@lists.linux.dev, 
 Patrik Jakobsson <patrik.r.jakobsson@gmail.com>, 
 Steven Rostedt <rostedt@goodmis.org>, simona@ffwll.ch, 
 syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com, 
 Takashi Iwai <tiwai@suse.de>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Mika Westerberg <westeri@kernel.org>
X-Mailer: b4 0.16.0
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
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Creating=20a=20PicoLCD=20through=20UHID=20triggers=20a=20sleeping-in-invali=
d-context
warning=20in=20picolcd_set_contrast().=20The=20driver=20calls=20hid_hw_requ=
est()
while=20holding=20picolcd_data::lock,=20which=20is=20a=20spinlock_t.
hid_hw_request()=20can=20allocate=20with=20GFP_KERNEL=20and=20wait=20for=20=
a=20reply
through=20__hid_request(),=20so=20it=20must=20not=20be=20called=20from=20th=
is=20spinlocked
section.=20The=20same=20pattern=20exists=20in=20the=20other=20output=20path=
s.

Serialize=20output=20report=20updates=20and=20requests=20with=20a=20separat=
e=20mutex.
Keep=20the=20spinlock=20for=20status=20and=20pending=20replies=20shared=20w=
ith=20raw_event(),
and=20drop=20it=20before=20submitting=20requests.=20Serialize=20the=20faile=
d-state
transition=20with=20output=20requests=20during=20removal.

Use=20the=20blocking=20LED=20callback=20and=20protect=20LED=20state=20updat=
es=20with=20the
report=20mutex.=20Move=20framebuffer=20reset=20outside=20fbdata->lock=20so=
=20the=20new
mutex=20is=20never=20acquired=20under=20that=20spinlock.

In=20a=20PREEMPT_RT=20QEMU=20guest,=20the=20original=20syzkaller=20reproduc=
er=20triggered
six=20sleep=20warnings=20with=20the=20baseline=20module=20and=20none=20with=
=20this=20change
during=20a=20four-second=20run=20(214=20iterations).=20Five=20rounds=20each=
=20of=20concurrent
LCD,=20backlight,=20two=20LED=20and=20UHID=20destroy=20operations,=20with=
=20and=20without
persistent-open=20framebuffer=20writes,=20completed=20without=20BUG/WARNING.
Physical=20hardware=20and=20suspend/resume=20have=20not=20been=20tested.

Fixes:=20d881427253da=20("HID:=20use=20hid_hw_request()=20instead=20of=20di=
rect=20call=20to=20usbhid")
Reported-by:=20syzbot+912222e4cb82423535fa@syzkaller.appspotmail.com
Closes:=20https://syzkaller.appspot.com/bug?extid=3D912222e4cb82423535fa
Signed-off-by:=20Aveline=20Noir=20<jm5905938@gmail.com>
---
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20+++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
+++++++++-------------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2023=20+++++++++++=
--------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20+++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20++++++++++++++-=
----------
=205=20files=20changed,=2067=20insertions(+),=2047=20deletions(-)

diff=20--git=20a/drivers/hid/hid-picolcd_backlight.c=20b/drivers/hid/hid-pi=
colcd_backlight.c
index=204b43b64537a3..9fe27437d26f=20100644
---=20a/drivers/hid/hid-picolcd_backlight.c
+++=20b/drivers/hid/hid-picolcd_backlight.c
@@=20-23,19=20+23,18=20@@=20static=20int=20picolcd_set_brightness(struct=20=
backlight_device=20*bdev)
=20{
=20=09struct=20picolcd_data=20*data=20=3D=20bl_get_data(bdev);
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_BRIGH=
TNESS,=20data->hdev);
-=09unsigned=20long=20flags;
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09data->lcd_brightness=20=3D=20bdev->props.brightness=20&=200x0ff;
=20=09data->lcd_power=20=20=20=20=20=20=3D=20bdev->props.power;
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,
=20=09=09=20=20=20=20=20=20data->lcd_power=20=3D=3D=20BACKLIGHT_POWER_ON=20=
?=20data->lcd_brightness=20:=200);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
diff=20--git=20a/drivers/hid/hid-picolcd_core.c=20b/drivers/hid/hid-picolcd=
_core.c
index=20d73e97c8b853..9d6bf75aba3d=20100644
---=20a/drivers/hid/hid-picolcd_core.c
+++=20b/drivers/hid/hid-picolcd_core.c
@@=20-77,7=20+77,7=20@@=20struct=20picolcd_pending=20*picolcd_send_and_wait=
(struct=20hid_device=20*hdev,
=20
=20=09if=20(!report=20||=20!data)
=20=09=09return=20NULL;
-=09if=20(data->status=20&=20PICOLCD_FAILED)
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)
=20=09=09return=20NULL;
=20=09work=20=3D=20kzalloc_obj(*work);
=20=09if=20(!work)
@@=20-89,23=20+89,27=20@@=20struct=20picolcd_pending=20*picolcd_send_and_wa=
it(struct=20hid_device=20*hdev,
=20=09work->raw_size=20=20=20=3D=200;
=20
=20=09mutex_lock(&data->mutex);
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
=20=09for=20(i=20=3D=20k=20=3D=200;=20i=20<=20report->maxfield;=20i++)
=20=09=09for=20(j=20=3D=200;=20j=20<=20report->field[i]->report_count;=20j+=
+)=20{
=20=09=09=09hid_set_field(report->field[i],=20j,=20k=20<=20size=20?=20raw_d=
ata[k]=20:=200);
=20=09=09=09k++;
=20=09=09}
+=09spin_lock_irqsave(&data->lock,=20flags);
=20=09if=20(data->status=20&=20PICOLCD_FAILED)=20{
-=09=09kfree(work);
-=09=09work=20=3D=20NULL;
-=09}=20else=20{
-=09=09data->pending=20=3D=20work;
-=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09=09spin_unlock_irqrestore(&data->lock,=20flags);
-=09=09wait_for_completion_interruptible_timeout(&work->ready,=20HZ*2);
-=09=09spin_lock_irqsave(&data->lock,=20flags);
-=09=09data->pending=20=3D=20NULL;
+=09=09mutex_unlock(&data->report_mutex);
+=09=09mutex_unlock(&data->mutex);
+=09=09kfree(work);
+=09=09return=20NULL;
=20=09}
+=09data->pending=20=3D=20work;
+=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
+=09mutex_unlock(&data->report_mutex);
+=09wait_for_completion_interruptible_timeout(&work->ready,=20HZ*2);
+=09spin_lock_irqsave(&data->lock,=20flags);
+=09data->pending=20=3D=20NULL;
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
=20=09mutex_unlock(&data->mutex);
=20=09return=20work;
@@=20-224,18=20+228,21=20@@=20int=20picolcd_reset(struct=20hid_device=20*hd=
ev)
=20=09if=20(!data=20||=20!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09spin_lock_irqsave(&data->lock,=20flags);
=20=09if=20(hdev->product=20=3D=3D=20USB_DEVICE_ID_PICOLCD_BOOTLOADER)
=20=09=09data->status=20|=3D=20PICOLCD_BOOTLOADER;
=20
-=09/*=20perform=20the=20reset=20*/
-=09hid_set_field(report->field[0],=200,=201);
=20=09if=20(data->status=20&=20PICOLCD_FAILED)=20{
=20=09=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09=09mutex_unlock(&data->report_mutex);
=20=09=09return=20-ENODEV;
=20=09}
-=09hid_hw_request(hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09/*=20perform=20the=20reset=20*/
+=09hid_set_field(report->field[0],=200,=201);
+=09hid_hw_request(hdev,=20report,=20HID_REQ_SET_REPORT);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09error=20=3D=20picolcd_check_version(hdev);
=20=09if=20(error)
@@=20-268,7=20+275,6=20@@=20static=20ssize_t=20picolcd_operation_mode_store=
(struct=20device=20*dev,
=20=09struct=20picolcd_data=20*data=20=3D=20dev_get_drvdata(dev);
=20=09struct=20hid_report=20*report=20=3D=20NULL;
=20=09int=20timeout=20=3D=20data->opmode_delay;
-=09unsigned=20long=20flags;
=20
=20=09if=20(sysfs_streq(buf,=20"lcd"))=20{
=20=09=09if=20(data->status=20&=20PICOLCD_BOOTLOADER)
@@=20-283,11=20+289,15=20@@=20static=20ssize_t=20picolcd_operation_mode_sto=
re(struct=20device=20*dev,
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-EINVAL;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
+=09=09return=20-ENODEV;
+=09}
=20=09hid_set_field(report->field[0],=200,=20timeout=20&=200xff);
=20=09hid_set_field(report->field[0],=201,=20(timeout=20>>=208)=20&=200xff);
=20=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=20count;
=20}
=20
@@=20-537,6=20+547,7=20@@=20static=20int=20picolcd_probe(struct=20hid_devic=
e=20*hdev,
=20
=20=09spin_lock_init(&data->lock);
=20=09mutex_init(&data->mutex);
+=09mutex_init(&data->report_mutex);
=20=09data->hdev=20=3D=20hdev;
=20=09data->opmode_delay=20=3D=205000;
=20=09if=20(hdev->product=20=3D=3D=20USB_DEVICE_ID_PICOLCD_BOOTLOADER)
@@=20-603,9=20+614,11=20@@=20static=20void=20picolcd_remove(struct=20hid_de=
vice=20*hdev)
=20=09unsigned=20long=20flags;
=20
=20=09dbg_hid(PICOLCD_NAME=20"=20hardware=20remove...\n");
+=09mutex_lock(&data->report_mutex);
=20=09spin_lock_irqsave(&data->lock,=20flags);
=20=09data->status=20|=3D=20PICOLCD_FAILED;
=20=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09picolcd_exit_devfs(data);
=20=09device_remove_file(&hdev->dev,=20&dev_attr_operation_mode);
@@=20-630,6=20+643,7=20@@=20static=20void=20picolcd_remove(struct=20hid_dev=
ice=20*hdev)
=20=09picolcd_exit_keys(data);
=20
=20=09mutex_destroy(&data->mutex);
+=09mutex_destroy(&data->report_mutex);
=20=09/*=20Finally,=20clean=20up=20the=20picolcd=20data=20itself=20*/
=20=09kfree(data);
=20}
diff=20--git=20a/drivers/hid/hid-picolcd_fb.c=20b/drivers/hid/hid-picolcd_f=
b.c
index=20a016dd9ca847..1ddf9d954107=20100644
---=20a/drivers/hid/hid-picolcd_fb.c
+++=20b/drivers/hid/hid-picolcd_fb.c
@@=20-91,7=20+91,6=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pico=
lcd_data=20*data,=20u8=20*vbitmap,
=20=09=09int=20chip,=20int=20tile)
=20{
=20=09struct=20hid_report=20*report1,=20*report2;
-=09unsigned=20long=20flags;
=20=09u8=20*tdata;
=20=09int=20i;
=20
@@=20-102,9=20+101,9=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pi=
colcd_data=20*data,=20u8=20*vbitmap,
=20=09if=20(!report2=20||=20report2->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
-=09if=20((data->status=20&=20PICOLCD_FAILED))=20{
-=09=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
=20=09=09return=20-ENODEV;
=20=09}
=20=09hid_set_field(report1->field[0],=20=200,=20chip=20<<=202);
@@=20-133,7=20+132,7=20@@=20static=20int=20picolcd_fb_send_tile(struct=20pi=
colcd_data=20*data,=20u8=20*vbitmap,
=20
=20=09hid_hw_request(data->hdev,=20report1,=20HID_REQ_SET_REPORT);
=20=09hid_hw_request(data->hdev,=20report2,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
@@=20-187,13=20+186,16=20@@=20int=20picolcd_fb_reset(struct=20picolcd_data=
=20*data,=20int=20clear)
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_LCD_C=
MD,=20data->hdev);
=20=09struct=20picolcd_fb_data=20*fbdata=20=3D=20data->fb_info->par;
=20=09int=20i,=20j;
-=09unsigned=20long=20flags;
=20=09static=20const=20u8=20mapcmd[8]=20=3D=20{=200x00,=200x02,=200x00,=200=
x64,=200x3f,=200x00,=200x64,=200xc0=20};
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
+=09mutex_lock(&data->report_mutex);
+=09if=20(READ_ONCE(data->status)=20&=20PICOLCD_FAILED)=20{
+=09=09mutex_unlock(&data->report_mutex);
+=09=09return=20-ENODEV;
+=09}
=20=09for=20(i=20=3D=200;=20i=20<=204;=20i++)=20{
=20=09=09for=20(j=20=3D=200;=20j=20<=20report->field[0]->maxusage;=20j++)
=20=09=09=09if=20(j=20=3D=3D=200)
@@=20-204,7=20+206,7=20@@=20int=20picolcd_fb_reset(struct=20picolcd_data=20=
*data,=20int=20clear)
=20=09=09=09=09hid_set_field(report->field[0],=20j,=200);
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
=20=09}
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20
=20=09if=20(clear)=20{
=20=09=09memset(fbdata->vbitmap,=200,=20PICOLCDFB_SIZE);
@@=20-232,9=20+234,10=20@@=20static=20void=20picolcd_fb_update(struct=20fb_=
info=20*info)
=20=09mutex_lock(&info->lock);
=20
=20=09spin_lock_irqsave(&fbdata->lock,=20flags);
-=09if=20(!fbdata->ready=20&&=20fbdata->picolcd)
-=09=09picolcd_fb_reset(fbdata->picolcd,=200);
+=09data=20=3D=20!fbdata->ready=20?=20fbdata->picolcd=20:=20NULL;
=20=09spin_unlock_irqrestore(&fbdata->lock,=20flags);
+=09if=20(data)
+=09=09picolcd_fb_reset(data,=200);
=20
=20=09/*
=20=09=20*=20Translate=20the=20framebuffer=20into=20the=20format=20needed=
=20by=20the=20PicoLCD.
diff=20--git=20a/drivers/hid/hid-picolcd_lcd.c=20b/drivers/hid/hid-picolcd_=
lcd.c
index=20318f19eac0e7..a1fdbfdfdef4=20100644
---=20a/drivers/hid/hid-picolcd_lcd.c
+++=20b/drivers/hid/hid-picolcd_lcd.c
@@=20-27,17=20+27,16=20@@=20static=20int=20picolcd_set_contrast(struct=20lc=
d_device=20*ldev,=20int=20contrast)
=20{
=20=09struct=20picolcd_data=20*data=20=3D=20lcd_get_data(ldev);
=20=09struct=20hid_report=20*report=20=3D=20picolcd_out_report(REPORT_CONTR=
AST,=20data->hdev);
-=09unsigned=20long=20flags;
=20
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return=20-ENODEV;
=20
+=09mutex_lock(&data->report_mutex);
=20=09data->lcd_contrast=20=3D=20contrast=20&=200x0ff;
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,=20data->lcd_contrast);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
+=09mutex_unlock(&data->report_mutex);
=20=09return=200;
=20}
=20
diff=20--git=20a/drivers/hid/hid-picolcd_leds.c=20b/drivers/hid/hid-picolcd=
_leds.c
index=206b505a753511..c6ae8ace1d3b=20100644
---=20a/drivers/hid/hid-picolcd_leds.c
+++=20b/drivers/hid/hid-picolcd_leds.c
@@=20-29,10=20+29,9=20@@
=20#include=20"hid-picolcd.h"
=20
=20
-void=20picolcd_leds_set(struct=20picolcd_data=20*data)
+static=20void=20picolcd_leds_set_locked(struct=20picolcd_data=20*data)
=20{
=20=09struct=20hid_report=20*report;
-=09unsigned=20long=20flags;
=20
=20=09if=20(!data->led[0])
=20=09=09return;
@@=20-40,14=20+39,19=20@@=20void=20picolcd_leds_set(struct=20picolcd_data=
=20*data)
=20=09if=20(!report=20||=20report->maxfield=20!=3D=201=20||=20report->field=
[0]->report_count=20!=3D=201)
=20=09=09return;
=20
-=09spin_lock_irqsave(&data->lock,=20flags);
=20=09hid_set_field(report->field[0],=200,=20data->led_state);
-=09if=20(!(data->status=20&=20PICOLCD_FAILED))
+=09if=20(!(READ_ONCE(data->status)=20&=20PICOLCD_FAILED))
=20=09=09hid_hw_request(data->hdev,=20report,=20HID_REQ_SET_REPORT);
-=09spin_unlock_irqrestore(&data->lock,=20flags);
=20}
=20
-static=20void=20picolcd_led_set_brightness(struct=20led_classdev=20*led_cd=
ev,
+void=20picolcd_leds_set(struct=20picolcd_data=20*data)
+{
+=09mutex_lock(&data->report_mutex);
+=09picolcd_leds_set_locked(data);
+=09mutex_unlock(&data->report_mutex);
+}
+
+static=20int=20picolcd_led_set_brightness(struct=20led_classdev=20*led_cde=
v,
=20=09=09=09enum=20led_brightness=20value)
=20{
=20=09struct=20device=20*dev;
@@=20-59,20=20+63,23=20@@=20static=20void=20picolcd_led_set_brightness(stru=
ct=20led_classdev=20*led_cdev,
=20=09hdev=20=3D=20to_hid_device(dev);
=20=09data=20=3D=20hid_get_drvdata(hdev);
=20=09if=20(!data)
-=09=09return;
+=09=09return=20-ENODEV;
+=09mutex_lock(&data->report_mutex);
=20=09for=20(i=20=3D=200;=20i=20<=208;=20i++)=20{
=20=09=09if=20(led_cdev=20!=3D=20data->led[i])
=20=09=09=09continue;
=20=09=09state=20=3D=20(data->led_state=20>>=20i)=20&=201;
=20=09=09if=20(value=20=3D=3D=20LED_OFF=20&&=20state)=20{
=20=09=09=09data->led_state=20&=3D=20~(1=20<<=20i);
-=09=09=09picolcd_leds_set(data);
+=09=09=09picolcd_leds_set_locked(data);
=20=09=09}=20else=20if=20(value=20!=3D=20LED_OFF=20&&=20!state)=20{
=20=09=09=09data->led_state=20|=3D=201=20<<=20i;
-=09=09=09picolcd_leds_set(data);
+=09=09=09picolcd_leds_set_locked(data);
=20=09=09}
=20=09=09break;
=20=09}
+=09mutex_unlock(&data->report_mutex);
+=09return=200;
=20}
=20
=20static=20enum=20led_brightness=20picolcd_led_get_brightness(struct=20led=
_classdev=20*led_cdev)
@@=20-87,7=20+94,7=20@@=20static=20enum=20led_brightness=20picolcd_led_get_=
brightness(struct=20led_classdev=20*led_c
=20=09data=20=3D=20hid_get_drvdata(hdev);
=20=09for=20(i=20=3D=200;=20i=20<=208;=20i++)
=20=09=09if=20(led_cdev=20=3D=3D=20data->led[i])=20{
-=09=09=09value=20=3D=20(data->led_state=20>>=20i)=20&=201;
+=09=09=09value=20=3D=20(READ_ONCE(data->led_state)=20>>=20i)=20&=201;
=20=09=09=09break;
=20=09=09}
=20=09return=20value=20?=20LED_FULL=20:=20LED_OFF;
@@=20-122,7=20+129,7=20@@=20int=20picolcd_init_leds(struct=20picolcd_data=
=20*data,=20struct=20hid_report=20*report)
=20=09=09led->brightness=20=3D=200;
=20=09=09led->max_brightness=20=3D=201;
=20=09=09led->brightness_get=20=3D=20picolcd_led_get_brightness;
-=09=09led->brightness_set=20=3D=20picolcd_led_set_brightness;
+=09=09led->brightness_set_blocking=20=3D=20picolcd_led_set_brightness;
=20
=20=09=09data->led[i]=20=3D=20led;
=20=09=09ret=20=3D=20led_classdev_register(dev,=20data->led[i]);
@@=20-159,5=20+166,3=20@@=20void=20picolcd_exit_leds(struct=20picolcd_data=
=20*data)
=20=09=09kfree(led);
=20=09}
=20}
-
-

--=20
2.56.1

