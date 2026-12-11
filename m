Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 645F4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 05:59:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=HM9XW1pk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CA37910E167;
	Fri, 11 Dec 2026 05:59:08 +0000 (UTC)
Received: from mail-pj2-f2.google.com (mail-pj2-f2.google.com [74.125.227.130])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AE29E10E167
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 05:59:02 +0000 (UTC)
Received: by mail-pj2-f2.google.com with SMTP id
 d9443c01a7336-2f45440bab6so1130045ad.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:59:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796968742; x=1797573542; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
 b=HM9XW1pkCl6eQ4jRmCcM2lsq98ymVdjj5DL4qC3lnuZvE0EZyx6JQI91mBOC96vD/A
 6g5CRsJW7n0g8g3qOS23WZAtYZc64LReZElAAM3/qe9HE/CnGjJw2Y2ylE5wQ1ajO+qp
 Qogr298CT3MpYmAHxm1V1rLtFT31zdcFtgKBI5Drq8Q1l7TWjTBgvz9r6cjfC0yZHy9T
 BaS64S6sxNVGGoOOfndNq6Pey+4qhw5BsmBXIvaFBOTrg/p+PDNs7vvFRUi1KwCI3h2D
 ls4f9HtMsPUfiGRj9e9CKN+96oiY+9W8eEBQ5ehkvZYYmWf1djkqq9nGloT95sQeNehT
 tptg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796968742; x=1797573542;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1gUo9NoTf+rbTK+IEDk798+i2u2QZ0eMhsUrm6BKTWc=;
 b=nqmBUy7FAv3JkW//0i1vYsBV/+6YM2ySVJAdkAm6AG2QTcwKBOoWyJCeF+UAwCsb8j
 twdgf0y5TrGGdrnlxcQMnzMDgqp/w5NAFadJ6EPKP38GSD6hHhWv6Uwmf3tUSITW2aUO
 JsViHolOJEhA+D0GrIOBPBwlIJbFNql1nCMuE7LUcbnR0cX3W3KxL3EYLujT4xk0G2Gq
 O0j8v8z+er7c9VP8V7ZmmpGpp+9XN3jh2nZOQ5RD+4THNxXZRzd80jMD/CeqRwENRLQ+
 Nx3KV0jCPMiW9G1dDUVMf362YFM9UPOPXQeTpTlSu+uHULpBOcMwaK62k/+sKDqFuCn6
 a1AQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHTuK+usFR7MpKEbbYL43meqSvNiHD5Fb5vPf0g/ijvh0SFfaYP1PWiHsDPAv3MxBxqz14BuBrNnfs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6FR8N/HmPzXttItQzt7F3W2l5NDodouJDPXh9G8+DWWLytLUY
 BZype3MoZPJ8YL2cqko1sdQEILwp5gmdim/DyyR6eElpd9RTnDrxcMaV
X-Gm-Gg: AZFdTZc8R2DyPv7IhkoASXhH/kNbJymdc2b+Jba2QIFai6Ql1bWhJ46iR6SCYP5rOUF
 1gb3SOZyn120DjPqs5aIeAg0oIWUy20YV7j2kJ7LwmyFP+vkom9fIvFvo02emahLdKMh/2sUwU9
 6faVFnZo8uP0/xpwkCrFTDioFVIoKBebas1N7YYDLtxeJq46bPgIqdLVKZRs8DEXXjc6vqWw3dY
 J3IdzxfzB/cmsa16RNDs9U2mLy5m2dxKKTPDCRN8ghwA5uac/czen3sy7HNP5kgmc4KRQcQFk0J
 Vf6SjfGdomgxItsWQ7r/ybyFF3zyn8LpY9UulAWa0Pm+1K4vxC91NJtR8OMp06xqrwNEDPJt6eW
 X7ll3StUn+Opcq2koPxr6IWrfavDE9JAgPradvhAxcXPZJs2xsCLK9ZcoI8NlvOt8P6lreLC0is
 JO2Ygzzrdif2L6MLNBsT7X6xxwP1aV0QT3g5f2XgSPHOsouw1Aui+Ft/LjTznTIobjDX6E5mFhZ
 3dffxGzW5ZmfC1j2I+byRwzHfv7Z01ySdCD+FnFL4iJ0DfYdvz//ts/Nd00njCLi8AQo/4ISZeH
 KaucAL/PgsDnWGPzxuKysDrxSybyEAOIILxwcWbiHpSh7VIq1url7LCiqS6kVoXEYlf9mUW2gPZ
 InAGXy7/VLuZzTpZuVdWKB28FKhZHgyhmsWko3XaUY/2l2cetM3ZsBBf8TnwgCNI=
X-Received: by 2002:a17:903:2442:b0:2f3:df56:bd90 with SMTP id
 d9443c01a7336-2f47bc4e620mr15767025ad.52.1796968742073; 
 Thu, 10 Dec 2026 21:59:02 -0800 (PST)
Received: from localhost (n106-71-19-159.sun21.vic.optusnet.com.au.
 [106.71.19.159]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f47d9a3413sm8673475ad.46.2026.12.10.21.58.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 21:59:01 -0800 (PST)
From: Aveline Noir <jm5905938@gmail.com>
Subject: [PATCH v3 0/2] HID: picolcd: Fix output-request and framebuffer
 locking
Date: Fri, 11 Dec 2026 16:49:36 +1100
Message-Id: <20261211-hid-picolcd-locking-v3-0-c86b731a50df@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: quoted-printable
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/2WMQQ7CMAwEv1L5jEXjAge+gjgkjmkMVVIlgJCq/
 r0JHDnOanYWKJJVCpy7BbK8tWiKFYZdBxxsHAXVVwbq6WTIGAzqcVZOE3ucEj80juhEDj3zkcg
 w1Oec5aafb/Vy/XF5ubvws6Wa4WwRdNlGDm2q0f1ftCqwrhvGZT1QogAAAA==
X-Change-ID: 20261211-hid-picolcd-locking-bee40cc5221c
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi=20Jiri,=20Benjamin,

This=20series=20moves=20PicoLCD=20output=20requests=20out=20of=20spinlocked=
=20sections
and=20fixes=20a=20deadlock=20between=20the=20last=20framebuffer=20close=20a=
nd=20the
deferred=20update=20worker.

I=20rebased=20v3=20on=20hid/for-next.=20Commit=207e1b58bd6d36=20("HID:=20wi=
imote:
initialise=20rumble_worker=20once=20per=20device")=20already=20added=20repo=
rt_mutex
to=20struct=20picolcd_data,=20so=20I=20dropped=20that=20hunk=20from=20patch=
=201.=20Patch=202
has=20the=20same=20code=20as=20v2=20and=20now=20carries=20Helge's=20ack.

The=20driver=20builds=20with=20PREEMPT_RT=20on=20this=20base.=20The=20runti=
me=20results=20in
the=20commit=20messages=20are=20from=20the=20earlier=20baseline.

v2:
https://lore.kernel.org/linux-input/20261120-mail-picolcd-v2-resend-2026112=
0-v2-0-d7531fa8061b@gmail.com/

Thanks,
Aveline=20Noir

---
Aveline=20Noir=20(2):
=20=20=20=20=20=20HID:=20picolcd:=20Move=20output=20requests=20out=20of=20s=
pinlocked=20sections
=20=20=20=20=20=20HID:=20picolcd:=20Avoid=20framebuffer=20last-close=20dead=
lock

=20drivers/hid/hid-picolcd.h=20=20=20=20=20=20=20=20=20=20=20|=20=202=20++
=20drivers/hid/hid-picolcd_backlight.c=20|=20=207=20++---
=20drivers/hid/hid-picolcd_core.c=20=20=20=20=20=20|=2046=20+++++++++++++++=
++++-----------
=20drivers/hid/hid-picolcd_fb.c=20=20=20=20=20=20=20=20|=2056=20+++++++++++=
++++++++++++--------------
=20drivers/hid/hid-picolcd_lcd.c=20=20=20=20=20=20=20|=20=207=20++---
=20drivers/hid/hid-picolcd_leds.c=20=20=20=20=20=20|=2031=20+++++++++++----=
-----
=206=20files=20changed,=2091=20insertions(+),=2058=20deletions(-)

base-commit:=2047d0d5ce3cfca63a04eabcbeef7086d06240ff97
change-id:=2020261211-hid-picolcd-locking-bee40cc5221c

