Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E15F1606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 08:01:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=AW93Fno/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FD7B1131AC;
	Fri, 11 Dec 2026 08:00:58 +0000 (UTC)
Received: from mail-106110.protonmail.ch (mail-106110.protonmail.ch
 [79.135.106.110])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3679910EDE3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:32:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail3; t=1796938322; x=1797197522;
 bh=ClzCFkqnBs33fxhMYXx281jggjpTUIZr3GhCjYnT0ic=;
 h=Date:To:From:Cc:Subject:Message-ID:Feedback-ID:From:To:Cc:Date:
 Subject:Reply-To:Feedback-ID:Message-ID:BIMI-Selector;
 b=AW93Fno/FtbD7uYHEVetm20JA6XwIOQMkpZozZAWbbAjGHCU9GLerClOXprwWlfcN
 aKqXEyeJgphIchIQx8AUmkI5TVkeg/3yeeJrfSfjuii1w6VBwyrXkxQBWavw6+XnoO
 SNS6NxbzL3BVIJXtTDMWI2YN5e5qKQEv5tLaP9cl+NbzEr/9yRYxZgYXkLJk071IYh
 cVg7lvDVbqm+jbFQe80+SwwZSQdc7rqSHrtoRqgiU8mr9msgFZKFCj1OWWSgz+5Uf8
 1nzmeG3yOhj/dKq0M8Kf9DM9gjTv+HT7plueHaRNWj64j6ry7p66aTbFdZYg/d6kiG
 uqklIURqXxsGA==
Date: Thu, 10 Dec 2026 21:31:52 +0000
To: "j@gnu.org" <j@gnu.org>
From: Scott Wells <gscottwells@protonmail.com>
Cc: "tzimmermann@suse.de" <tzimmermann@suse.de>,
 "maarten.lankhorst@linux.intel.com" <maarten.lankhorst@linux.intel.com>,
 "mripard@kernel.org" <mripard@kernel.org>,
 "airlied@gmail.com" <airlied@gmail.com>, "simona@ffwll.ch" <simona@ffwll.ch>,
 "robin.clark@oss.qualcomm.com" <robin.clark@oss.qualcomm.com>,
 "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH v4] drm/fb-helper: Keep blanked outputs off across restore,
 hotplug and pan
Message-ID: <CV2Njm3wqTLeAsIZWEetxayGjYbUTDFRF7lE3IvQHY03GT9XP763niFFa6-N-3YbDrH-Z5i3Vb_eQ-eg4UKhwwWArayW_cenGEs_e_grLQU=@protonmail.com>
Feedback-ID: 4313314:user:proton
X-Pm-Message-ID: 4dfba5514bef683d70e6fbb0ae822923bee23c2f
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Fri, 11 Dec 2026 08:00:19 +0000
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
X-Spam-Status: No, score=-8.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hello Anush and DRM maintainers,

I reproduced the blanked-output reactivation behavior on physical
NVIDIA hardware. This is a corroborating observation on an unpatched
kernel, not a test of your proposed correction.

Environment:
- Pop!_OS 26.04, kernel 7.2.15-76070215-generic
- Proprietary NVIDIA driver 580.178.04, GTX 1060 6GB (10de:1c03)
- Intel UHD 770 (8086:a780), Core i7-14700K, MSI MPG Z790 Carbon WiFi
- nvidia_drm modeset=3DY, fbdev=3DY
- Two NVIDIA DisplayPort outputs, 3840x2160 at approximately 60 Hz
- COSMIC exclusively on Intel; all virtual consoles mapped to Intel
- No NVIDIA DRM clients or checked device consumers reported before
=C2=A0 the controlled test

After verifying that fb0 and card1 belonged to the NVIDIA device, I
requested framebuffer power-down:

=C2=A0 =C2=A0 echo 4 | sudo tee /sys/class/graphics/fb0/blank

Both enabled CRTCs became inactive. I then opened and closed the DRM
primary device without issuing explicit modesetting requests:

=C2=A0 =C2=A0 python3 -c 'import os; fd =3D os.open("/dev/dri/card1", os.O_=
RDWR); os.close(fd)'

Debugfs state (/sys/kernel/debug/dri/1/state):

=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 before open/close =C2=A0 =C2=A0after open/close
=C2=A0 =C2=A0 crtc-0 enable =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-0 active =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-1 enable =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01
=C2=A0 =C2=A0 crtc-1 active =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A00 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A01

The framebuffer sysfs blank value remained 4. Kernel taint remained
12289. The outputs became active without an explicit unblank request.
The sysfs blank value is not an independent TIOCL_BLANKEDSCREEN
measurement; my test differs from the automatic fbcon blanking test.
State was sampled before and after the open/close pair, not between
those operations.

The NVIDIA device had previously been detached and reattached during
this boot. I have not yet repeated the test following a fresh boot,
traced the kernel call path, or tested the proposed patch.

The available System76 candidate (85665d8) still uses the older
DRM helper layout. Its unforced framebuffer restore calls the ordinary
modeset commit, which passes active=3Dtrue on atomic drivers, without
checking the previous blanking request. The candidate has not been
booted or runtime-tested.

I would be interested in testing a revised correction on this hardware.
Please let me know if additional measurements would be useful.

Regards,

G. Scott Wells, Security+, A+
Senior Systems Engineer =E2=80=94 Enterprise Endpoint & Directory Services

Savvy Mac Systems, LLC
Cross-platform systems engineering (Windows =C2=B7 macOS =C2=B7 Linux)

Website: https://savvymacsystems.com
GitHub: https://github.com/SavvyMac
LinkedIn: https://linkedin.com/in/scott-wells-7b4b615



Sent with Proton Mail secure email.
