Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A371606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:30:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UrhD/aBW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D1C7A10E17F;
	Sat, 19 Dec 2026 04:30:36 +0000 (UTC)
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com
 [209.85.208.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7B9B110E17F
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:30:30 +0000 (UTC)
Received: by mail-lj1-f177.google.com with SMTP id
 38308e7fff4ca-3b035644debso24767961fa.3
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:30:30 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797654628; cv=none;
 d=google.com; s=arc-20260327;
 b=JNdE7BRvyUGkEtGElq3MZ+eqIe9TsnCCMK04X0R6uZljb+FN1O4F4xllkZaHDUaNw+
 lQ0UGVxNd/eExUNEiDWeTt4mSSuRifiPSAQzK8TzbtfibzGVSlHLr7MBVLlZJnqCY9ua
 R+SbcvvQKAdONXD1VBmuwLU79w68D+rPPmBFDsZ86YFmElpZ5lHKBSLc0mp5hHYD+wTZ
 9fIVFVObL7Yp9QuIbrJllXPHgG8aDD5oev4IIMv9zM/zC5ySbGw1Z+PCsZ/N8EMHCn8U
 +Jbj/2SQaBnt1USYeQAfaFUN5b8l5lJaF7AlFZcJJcOhS7bPK9VN24zulzHucU5qsFuI
 RmnQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
 fh=FrZ64yCvRZWu90HDWBrG+zaCs3bUoJS4Ry4wH1k95m0=;
 b=CBPeXLsgPu8QRKm58RRPnG6asuPfjtV9QCIFpbObNvizt0NnGK0/qkoT+K56d3pZA2
 Zy+qwLC/IaePOzUP2bM/OxLGzR579vyfpK/C7mqiGB5u/r4uc4627dqRgpdjXoHlAq+A
 mGLlTgcjwY3dBsKiFXHEH2+Zdq1hFg4FHOt4zx28hThrSMvOLlOU5j0SXkQt4LaTdy2x
 Qn2ECZAhCDmUO522FXQzbR9muKVqt5iglWHNBYW5B1D/RshF8VRaZbnDTi13XfnTTISa
 rRxTHZJMXoEEU/k2P65/xV6SwAeJL7DwpASr7rRaVjP1y53IcmYGWX2kHbuAjROanbV2
 ey3A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797654628; x=1798259428; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
 b=UrhD/aBWkLcGjR0EU/YQU2veH1ll1oGqjUmUbdHqpkrvbZmBWW4wJYDEkh/k23Mb5x
 Cg/Luxyc/RQoUuP47JPMams9UPTNWdDbl44rvYOKZpeJ9roQ8E3sWfvdTPlAcmQMOAO2
 G7b7RVtWNHTTPcvBrLJMZYANfIsRNuR1e4zHbeuMhowBGtcrxUDgfGzVr189n6rWSOqk
 VKmYbQst7D8VoNvbzVGuzpEeC//RaIXSlmb17qRI5pc0E1KWo9MpCOZs/rGgaHb/9MeF
 nTDsiU7TNn4I8LbQlB4P7ZwpEClKpv6uKrQbJDZ/3Q54FVUo0QL9tcS6/g+pwtXjX1KY
 r1tQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797654628; x=1798259428;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=7y5TKxC3761BUmjd1AzfDtFtK8UQ1lF87ldSQCVlCsY=;
 b=hks3+p0L+pQsXQuPARfiCtpnuQ5Q2xgcnAqkUbevfEdUQQ3gDVeydcxvz5e8rosrDA
 B9KuBqHvfPQgeOLFkWRmwJBnX26amGBIXGW/Fqt4oMSdIS7ZIW6jI4lMgbMv74XFcYNq
 5c8dtHoFQHMI/YpSrwcrncnsuk+wpvCyfo/Q5hW1IKeUhVaB0cEo8De2CMn37qC1HghQ
 viVLKJ4WL555OHtkqGmlvjxm0jbkPW6AgRolH2JJP8e9WOUUvfio0ejiaK/fg0ohLh8c
 +HiP/4AH6C4jN+Ey/tnLe1sp7GL9P6Lbt5cfDoheosSYdlCaoTvpr00g5Ur73Q997OBa
 l2yw==
X-Forwarded-Encrypted: i=1;
 AL+hErFIbvO3W+Zx/lnFs5eSaW+/7HhCWqujDWF9kuQlzXVzD8oit0ZjC1kl/m03x091B/mns/nLDXi9MAY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGIE/etlfHjZnSuninDRPPz3kek1G6Wb759bKtD/VKPzv/0uL4b
 +VQKu78OlOxsSWRr5Nf0FBg3uPJvAR8vHyoSCPzKSxJ9Q2L1nOqVp7PXVKw89lU5Eu7feN4Agqa
 S+vzrMqTRGvAObts6vc2Gtdh+635x+/U=
X-Gm-Gg: AZFdTZeL/sigI/l9PWosS4bDOBlGb0aWBbbeLAksyj7QQFD4qno6IjXOOAoJD3sOjTj
 YfvHLnBQQ820aq5hSTR9KH9m3EPt9FU/C0jGQr0gskpqsU7jEHtPuMqnO4J6oHseq7RdjdgDIxT
 d0XHK+ZyekNquhyF9oHTbYhMU7g+vh98vX0YMYzmR6QVRhjVgiVrEfhMHtqQZ+dUGJ6SmO6Nrsk
 +Ck1i4PB7vFf49StlOgUJzg/ALUzjH3pL9MjQ7iqr3OZ4+N3E/wJah4z1gX1TQkITz1knzUwZaK
 k2wXXPjpHjj459ZWJbMugGkZ46H1CYxmDFFQ2VPPAHezQp8OKQBFhpqg4+VR22IdMtqIDe7A3WP
 5r6u+Ho5jhD9cyf3FdEQ2kN1cW1eHCwdhM24O9KJwxFVZSzQhsVtStczLWDbjg3CmXUly1vBTKh
 CjGEFFfi7rt86fF+RMGA==
X-Received: by 2002:a2e:a813:0:b0:3b0:2810:8c45 with SMTP id
 38308e7fff4ca-3be7cf8d763mr816981fa.10.1797654628253; Fri, 18 Dec 2026
 20:30:28 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com>
 <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
In-Reply-To: <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
From: Fabio Piparo <holofermes@gmail.com>
Date: Fri, 18 Dec 2026 23:30:01 -0500
X-Gm-Features: Aa3M54rziLyb3RPbYr0Ak6zQiW6-KV-pFkpIZ1b5Ao30h2HSyYkgkvraiiLv-eM
Message-ID: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the SSD1322
 to it
To: Javier Martinez Canillas <javierm@redhat.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, 
 Amit Barzilai <amit.barzilai22@gmail.com>,
 Mario Limonciello <mario.limonciello@amd.com>, 
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-2.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Javier,

Thanks for the detailed review, much appreciated.

On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
<javierm@redhat.com> wrote:
> Instead, what about adding an .init and .set_contrast function pointers
> to struct ssd130x_deviceinfo ? That way, you could for example use the
> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
> .init, instead of unconditionally call to the ssd132x_init() helper.
>
> The same comment applies for the rest of your logic, I really think that
> you could make extend the other ssd132x helpers to accommodate for the
> SSD1322 differences.
>
> For example, having a device_info .nibble_hi_first, .segment_width and
> .needs_write_ram fields for ssd132x_update_rect(), etc.
>
> I believe doing it this way would make the driver more organized. But
> maybe I'm missing subtleties, so I want to know your thoughts on this.

This approach makes sense, and I'll rework v2 along those lines.

My understanding is that on SSD1325 and SSD1327, one column address is
2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
and 2 bytes, while each byte still holds 2 pixels. My direction would be
to use segment_width for column addressing and alignment, while buffer
sizing, pitch, and the packing loop need to stay at 2 pixels per byte.
But, since v2 touches the shared ssd132x path and the init and contrast
dispatch for existing variants, I'll only be able to test it on SSD1322
hardware here and not on SSD1325 or SSD1327.

Finally, before I re-spin: Mario's connector luminance v12 rewrites
the same contrast and backlight dispatch as the .set_contrast prep
patch. Should I base v2 on current drm-misc-next ahead of it, or wait
for his series to land first? I'm not sure what's the proper etiquette.

Thanks,
Fabio/
