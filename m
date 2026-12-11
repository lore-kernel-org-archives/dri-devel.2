Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E17C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:59:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xUDSm7mx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 868A010E253;
	Fri, 11 Dec 2026 05:59:47 +0000 (UTC)
Received: from mail-pj2-f5.google.com (mail-pj2-f5.google.com [74.125.227.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFD7410E25D
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:59:41 +0000 (UTC)
Received: by mail-pj2-f5.google.com with SMTP id
 d9443c01a7336-2f04158d3cbso1984815ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:59:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796968781; x=1797573581; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=uL96uOCxCumvIH7GKC06aAUWREptVFRT+A+BKeloeJg=;
 b=xUDSm7mx54f0Xtul9SR8XCmNGOlZccZPj/ZjJUU1/9RXfTgVpZVIpo7FIyPtViCAsn
 2xNZbQqoKJAZ/i9KAZlJFQNAbQ0et+tDEQs8vJKobJ+PK0ZhrLENKUlR/iSzh3K4N+p8
 axl0hd0HFoV8uKeAVGA8dxhNwygECBU8/nQoAjtgHjOPabFmSUmXLN4YVrYt12Buzdee
 jYv/P7ZI5qnYqvMF81ebiVeGuC10J5jn9mNHT8PKk8OXb6eFEH5gFeNPyc2Gig8Nzrbi
 2lLg3XMUTNkd6FaxilA8YOv+AYrLT43bF8fVZJjUHcQIyqr0HIHp7dX32QirKRHLa35K
 psVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796968781; x=1797573581;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=uL96uOCxCumvIH7GKC06aAUWREptVFRT+A+BKeloeJg=;
 b=kL4uDkxE41Oj9e93HwYDh8726NzCplPi2rMZ+fSBW7L8EPCCVOw4PNPvXiKMY2NtI4
 OlMpjrog7Pf7MG9iqTXxegGvFcjtHZ2HGkW0XIBKJipQ+QkzyueqLzRPKP1XHDpwg6Ia
 PVOiP3xVqlS7hwXv8xEwgBfXgrRqHtvA/Te0JriiKUxEu7owQxPfQYRnDu4yvliMMrEb
 SMr7EpWclqNczXkynPR35zp0jWjnG+g8n+H1DFbL4uDTfc+WiDX/iPL5/uqpAebSNiuR
 pG6oh+VcmkeIqgJDVCeoKim0wm5HHzQ0CXK4j342gQuM5gupD7MspqzogcqHZDfoJM4f
 8aow==
X-Forwarded-Encrypted: i=1;
 AL+hErFzdaCcW/hUeZhUx7WfeFM0bDj4mLlZV66OA5AVxU4anzDB8RCQHjy5OVWEXCf4wr+Rc6ThhBYzb6w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGamYGtb6Djx7TPBk8PCuecFVygaH5g2hx2FlFBtN/WFj9YfbyL
 2piDJtuXTRbGtcdbngeoXoY/xmBo/BytD0xj4bXBqcqJAV8WrAfdazB1
X-Gm-Gg: AZFdTZeyFnU7blKAlHHWoCTP+VfPeuH0yUI/cqrgIb42Xod/ILvEKcHASx10QjQuiWU
 mz0WXMWpAg0QvgpaGYJZqmHeoMFnlYscCFup2cJF+92NTfybUNn9J0zhp5oiSa/hC/yNwdEY88F
 7f4HzrHbVz/A9PekG+mPsBZRPQloqaEF3gXjzJxtGmQfuGoi4w2kcXkpY8qPu2cBS7boKTBraeB
 ISt6uFPmphvO+lNfXmCb71tUvAXiuKSWgDdG+nbzGh7TM/akJfWrcfnC/5ZWK084TypaD3llHt4
 xk/AmLNcoSFJfTqWM/9pQ+Pwgyk6KHEvmIc5OCe4BGvl7HhKT37ufh4gci6H6rw7pudBv2TZCKU
 pGiADrzxpBXyDUsDjM2fZ3hcyqAdyJSooNx11mJoL4JUmA4ILqOJD1WMm3/iNiMiSL5VpWT8oxR
 KX7yHJXG9f8/oPELmSCwGnPcLJmrhWlczsKyjKq/+8MMw5kiXGWjE7c5DAJS+AMRYiRLFbLqn+F
 7n4Kt0nBYVDWbPXhe0tdmfrZQlYFXr3PRgxtnk5GuwpMtSM0T12Fp/oLD8AtVgQ8wwWuWMOrVWB
 IJyJQGFjPrXlAYy62t9kEOwH4ENwym/i0zQj15v6zMh86zqsQ/itt8bFD9cwJ0BeDFdGdZxQbyE
 9nWq6A3f4MTXbeooOQjBM8XDfx26lehinOHAGMP/WV4RbWA5o2PXAvE54Ht6XhT0=
X-Received: by 2002:a17:902:ccc8:b0:2f0:7e65:bf0b with SMTP id
 d9443c01a7336-2f47b8fae98mr17442415ad.24.1796968781216; 
 Thu, 10 Dec 2026 21:59:41 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au.
 [106.71.19.159]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.59.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 21:59:40 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Date: Fri, 11 Dec 2026 16:49:38 +1100
Subject: [PATCH v3 2/2] HID: picolcd: Avoid framebuffer last-close deadlock
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
Message-Id: <20261211-hid-picolcd-locking-v3-2-c86b731a50df@gmail.com>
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

Closing=20the=20last=20framebuffer=20descriptor=20can=20deadlock=20against=
=20PicoLCD's
deferred=20update=20worker.=20fb_release()=20holds=20info->lock=20while=20w=
aiting=20for
deferred=20work,=20and=20picolcd_fb_update()=20takes=20the=20same=20lock.=
=20Lockdep
reports=20the=20cycle=20through=20deferred-work=20completion=20and=20fbdefi=
o_state->lock.
Repeated=20framebuffer=20open/write/close=20with=20concurrent=20device=20de=
struction
reproduces=20the=20hang=20in=20a=20PREEMPT_RT=20QEMU=20guest.

Use=20a=20private=20update=20mutex=20in=20the=20deferred=20worker=20instead=
=20of=20info->lock.
Take=20it=20in=20picolcd_set_par()=20as=20well=20to=20preserve=20serializat=
ion=20of=20pixel
format=20conversion=20and=20framebuffer=20updates.=20Initialize=20it=20befo=
re=20exposing
the=20framebuffer.

The=20test=20with=20the=20preceding=20output-request=20fix=20hung=20in=20th=
e=20first=20round
and=20reported=20a=20circular=20locking=20dependency.=20With=20this=20chang=
e,=20all=20five
rounds=20completed,=20including=2029=20successful=20framebuffer=20write=20c=
ycles=20and
concurrent=20LCD,=20backlight,=20two=20LED=20and=20UHID=20destroy=20operati=
ons,=20without
BUG/WARNING.=20The=20original=20syzkaller=20reproducer=20and=20persistent-o=
pen
framebuffer=20tests=20also=20passed=20again.=20These=20are=20bounded=20virt=
ual-device
tests;=20physical=20hardware=20and=20suspend/resume=20remain=20untested.

Fixes:=203efc61d95259=20("fbdev:=20Fix=20invalid=20page=20access=20after=20=
closing=20deferred=20I/O=20devices")
Acked-by:=20Helge=20Deller=20<deller@gmx.de>=20#=20fbdev
Signed-off-by:=20Aveline=20Noir=20<jm5905938@gmail.com>
---
=20drivers/hid/hid-picolcd.h=20=20=20=20|=20=202=20++
=20drivers/hid/hid-picolcd_fb.c=20|=2033=20++++++++++++++++++++++-----------
=202=20files=20changed,=2024=20insertions(+),=2011=20deletions(-)

diff=20--git=20a/drivers/hid/hid-picolcd.h=20b/drivers/hid/hid-picolcd.h
index=20846a8ceb95ac..33e6654ca08b=20100644
---=20a/drivers/hid/hid-picolcd.h
+++=20b/drivers/hid/hid-picolcd.h
@@=20-115,6=20+115,8=20@@=20struct=20picolcd_data=20{
=20struct=20picolcd_fb_data=20{
=20=09/*=20Framebuffer=20stuff=20*/
=20=09spinlock_t=20lock;
+=09/*=20Deferred=20I/O=20runs=20while=20fbdefio_state->lock=20is=20held.=
=20*/
+=09struct=20mutex=20update_lock;
=20=09struct=20picolcd_data=20*picolcd;
=20=09u8=20update_rate;
=20=09u8=20bpp;
diff=20--git=20a/drivers/hid/hid-picolcd_fb.c=20b/drivers/hid/hid-picolcd_f=
b.c
index=201ddf9d954107..40e5481c919f=20100644
---=20a/drivers/hid/hid-picolcd_fb.c
+++=20b/drivers/hid/hid-picolcd_fb.c
@@=20-231,7=20+231,8=20@@=20static=20void=20picolcd_fb_update(struct=20fb_i=
nfo=20*info)
=20=09struct=20picolcd_fb_data=20*fbdata=20=3D=20info->par;
=20=09struct=20picolcd_data=20*data;
=20
-=09mutex_lock(&info->lock);
+=09/*=20fb_release()=20flushes=20this=20work=20while=20holding=20info->loc=
k.=20*/
+=09mutex_lock(&fbdata->update_lock);
=20
=20=09spin_lock_irqsave(&fbdata->lock,=20flags);
=20=09data=20=3D=20!fbdata->ready=20?=20fbdata->picolcd=20:=20NULL;
@@=20-258,11=20+259,11=20@@=20static=20void=20picolcd_fb_update(struct=20fb=
_info=20*info)
=20=09=09=09=09spin_lock_irqsave(&fbdata->lock,=20flags);
=20=09=09=09=09data=20=3D=20fbdata->picolcd;
=20=09=09=09=09spin_unlock_irqrestore(&fbdata->lock,=20flags);
-=09=09=09=09mutex_unlock(&info->lock);
+=09=09=09=09mutex_unlock(&fbdata->update_lock);
=20=09=09=09=09if=20(!data)
=20=09=09=09=09=09return;
=20=09=09=09=09hid_hw_wait(data->hdev);
-=09=09=09=09mutex_lock(&info->lock);
+=09=09=09=09mutex_lock(&fbdata->update_lock);
=20=09=09=09=09n=20=3D=200;
=20=09=09=09}
=20=09=09=09spin_lock_irqsave(&fbdata->lock,=20flags);
@@=20-277,13=20+278,13=20@@=20static=20void=20picolcd_fb_update(struct=20fb=
_info=20*info)
=20=09=09spin_lock_irqsave(&fbdata->lock,=20flags);
=20=09=09data=20=3D=20fbdata->picolcd;
=20=09=09spin_unlock_irqrestore(&fbdata->lock,=20flags);
-=09=09mutex_unlock(&info->lock);
+=09=09mutex_unlock(&fbdata->update_lock);
=20=09=09if=20(data)
=20=09=09=09hid_hw_wait(data->hdev);
=20=09=09return;
=20=09}
=20out:
-=09mutex_unlock(&info->lock);
+=09mutex_unlock(&fbdata->update_lock);
=20}
=20
=20static=20int=20picolcd_fb_blank(int=20blank,=20struct=20fb_info=20*info)
@@=20-332,17=20+333,24=20@@=20static=20int=20picolcd_set_par(struct=20fb_in=
fo=20*info)
=20{
=20=09struct=20picolcd_fb_data=20*fbdata=20=3D=20info->par;
=20=09u8=20*tmp_fb,=20*o_fb;
+=09int=20ret=20=3D=200;
+
+=09mutex_lock(&fbdata->update_lock);
=20=09if=20(info->var.bits_per_pixel=20=3D=3D=20fbdata->bpp)
-=09=09return=200;
+=09=09goto=20out;
=20=09/*=20switch=20between=201/8=20bit=20depths=20*/
-=09if=20(info->var.bits_per_pixel=20!=3D=201=20&&=20info->var.bits_per_pix=
el=20!=3D=208)
-=09=09return=20-EINVAL;
+=09if=20(info->var.bits_per_pixel=20!=3D=201=20&&=20info->var.bits_per_pix=
el=20!=3D=208)=20{
+=09=09ret=20=3D=20-EINVAL;
+=09=09goto=20out;
+=09}
=20
=20=09o_fb=20=20=20=3D=20fbdata->bitmap;
=20=09tmp_fb=20=3D=20kmalloc_array(PICOLCDFB_SIZE,=20info->var.bits_per_pix=
el,
=20=09=09=09=20=20=20=20=20=20=20GFP_KERNEL);
-=09if=20(!tmp_fb)
-=09=09return=20-ENOMEM;
+=09if=20(!tmp_fb)=20{
+=09=09ret=20=3D=20-ENOMEM;
+=09=09goto=20out;
+=09}
=20
=20=09/*=20translate=20FB=20content=20to=20new=20bits-per-pixel=20*/
=20=09if=20(info->var.bits_per_pixel=20=3D=3D=201)=20{
@@=20-369,7=20+377,9=20@@=20static=20int=20picolcd_set_par(struct=20fb_info=
=20*info)
=20
=20=09kfree(tmp_fb);
=20=09fbdata->bpp=20=3D=20info->var.bits_per_pixel;
-=09return=200;
+out:
+=09mutex_unlock(&fbdata->update_lock);
+=09return=20ret;
=20}
=20
=20static=20void=20picolcdfb_ops_damage_range(struct=20fb_info=20*info,=20o=
ff_t=20off,=20size_t=20len)
@@=20-506,6=20+516,7=20@@=20int=20picolcd_init_framebuffer(struct=20picolcd=
_data=20*data)
=20
=20=09fbdata=20=3D=20info->par;
=20=09spin_lock_init(&fbdata->lock);
+=09mutex_init(&fbdata->update_lock);
=20=09fbdata->picolcd=20=3D=20data;
=20=09fbdata->update_rate=20=3D=20PICOLCDFB_UPDATE_RATE_DEFAULT;
=20=09fbdata->bpp=20=20=20=20=20=3D=20picolcdfb_var.bits_per_pixel;

--=20
2.56.1

