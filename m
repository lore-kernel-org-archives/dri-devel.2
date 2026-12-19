Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9D14606A331
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 07:24:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=j3GqsrDC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 09D0D10E08C;
	Sat, 19 Dec 2026 07:24:53 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79DE410E13D
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 07:24:46 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-5364d86f7f0so33555991cf.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:24:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797665085; cv=none;
 d=google.com; s=arc-20260327;
 b=g4e0wP7AYajxNd0E8ghsEqCOi+FuOYSyECBuxsCZXTjhZbG/3rx4gn6zH2XCjSiPbt
 uTzOTHWZrY9itu50czgRMV33lwux5TfvgE0s948i0Oi9lr5ERdDw/g2xdmdBQjbx+/84
 8WHYp33D8jsalwxc/wnxODZ6n5ZDTIBFxnmBrvcmCroI9CDL1RAz3vlP7ECOGATGRgH4
 8vNwZ+8yXfBS+WOxDqUegz1PirvQaIYVNBlpIb12jZlx5jxIaLEOxvhpEVvDUv10vFvX
 q15s5odH5grs1KwYhYAd/lbvEyM3MZxxbNocVdG7tp8aSKApph3NMiVZ4r2T/s+7p+4o
 oSXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
 fh=VxvxJScOLI3RmEbDTvffQGvV/VLPxae8Xbx2ju6KZos=;
 b=BhBdJYhwP16alJ7H3XXSv6cGgf7bfmPsceIo7LgqAnncxqhBKduHR1w1h9ypiQ8z2/
 w9cuaFzdaLlL9UZ7wC6EVcyqxCDrVrKAKC9Y6PO/MAT0yHbCVhFmINtD+DLH871pymY6
 SvdMXpV0cwXSUriaXp0DfHlUVFRNPCf9AB8urDQKIvq4Zn3rU9bgluIHMe7joreEQpiu
 f7cD4yxD44NOXu2Uvy1BUvbcSEgcZg4jNFpMUoFySt0F3KM4Iq1mbeJPPagQrhfS6fJj
 djBTVfgCvTNURPHo1GHHZjpPamw1OIdoLPyt10/b469X6fysV083ibAcPLS+22by/W+m
 je6Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797665085; x=1798269885;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
 b=j3GqsrDCrdpLYQTguNKuxqvlLj43Y/6mBiwBPXXP1h65NBpVM7rr6+AWIZ9iiHmBIR
 +57SDSJzaRpnRBaibdDEPEov7thjVrZAQ9a/N7QpO3adlPzK7TtINBgB21Ch2lM+rNPD
 q0dalHb35h/8VYfU1592X+rSWZdmJiwpX8nM4yMHgT5vLk4Uo/dEhNBzBNy71vtdo7Xd
 LYaRh7nP/zLbEXzitVkq8GYp2qfLt5XxTIbURHeJKoMNrLfWJBIina651OYTuva4y7ci
 xTXpgu4gZxOBUu93DuFcS28k6TtzlFW4ToareX9lWjJglGi86V03LcpioXFvA4m2oSUO
 /VXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797665085; x=1798269885;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=kbQqVK1LrbqzinZ9+xKRwUjVsBNvRFxrCp6Bi/8A78k=;
 b=dVrfgpO2FBp4mb/Qnwb801RrBhVs5gQPcW098C5lk9XBzZBPhUYuR6H9AmsqETR2Ay
 SjLhwNxTYgGewovZmDelO8NGc679ztGCC0+eXVtLUNNEkCpNfas63QDckC0bXdJdlZ0M
 q03OdGpYTirLVxuV2SLkvLKp/bf3ULbSGCxeGE0eGMyzjifK6HXWC/2fvJhSAcHa6iRA
 qr0+SWiNZgiPq6UO5k5vgLjVssZPuVRsy1XIhysEedQobiitjuRHi2irwH79grBs4dWI
 L2LyK+FsDC4gXxt+WVUR6PTmh/SLVM3smQZMRa+Xf5bTmclIxiEZQ+jAqFv8uPXX6+nk
 cTYw==
X-Forwarded-Encrypted: i=1;
 AL+hErFRbdKBHV8+qaM14mw7ptkX2i3Fu8T5/Fk1J0BM7RzxO1gjUsW/gGFf1xH0EDOy1sY2OkGLTM2e5l4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGbEtNU5V9v2N/qeLr4lQ7ygNzlUF5Uq+gyqzHI1wwphm2B1GKg
 RqbPYuycQgI+B4cXfnBlbf4xupY7wgJFJ2kbf5eSsNEPl5TqGavKmDAy6m0Np/SjzvigVgOB3HY
 vhneGlLjxE/zglxDcOI3B4e++xfkKvUdUVSNMN1rX
X-Gm-Gg: AZFdTZftAKpVLC3ibSxZe8U4PzKpc2yN5myQrcH52cabx9fSbho7t5o2M1GZyxebUkC
 ssGyTH/DhUu0KtVeb1vHKe89G3uH9u97FtPCp+SGmRQWIrMX/jLluwqoF/BOH7Vun6BPBJNXD3J
 lMQ8p7Zas8kC5gd+PaKBAfW5bFDuBxlIs00Wi3yEAURJj1+oDuOSe6IOJGMBf4REtG3be/DbiHn
 bR+xbgf6ENK9cAud8CUh5CbWzBsNhCpm4bcOXVoxLEjfHHoVPL5c/05XYshrZoO1L25dii25nMO
 fGRKsTz6YVQj3Q+sIq/EGoppTlOtfwUq+lZ7NQHqUJbKdGolXUv6gxA8w4sywpMnvhMooX3gHeZ
 60toyhWOEj/cc5EotUNHsmt3+G9M9qPUYXqfcTnm9FXKkQsryUpVWhQINxsZ8tTMBZRmbrkxod6
 2iSoNZIHQJHQ==
X-Received: by 2002:a05:622a:1baa:b0:560:2430:f975 with SMTP id
 d75a77b69052e-5606c4a8b84mr9223071cf.69.1797665084795; Fri, 18 Dec 2026
 23:24:44 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 23:24:42 -0800
In-Reply-To: <ayYItNsuTvvbVrTa@Oarora>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
 <ayYItNsuTvvbVrTa@Oarora>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 23:24:42 -0800
X-Gm-Features: Aa3M54odxvKwC4uu55GzDfJV7IXEZDTL-ly_iXUsEoY471BWZ2qKSv_605p-of0
Message-ID: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
To: Oarora Etimis <oaroraetimis@gmail.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Harry Wentland <harry.wentland@amd.com>, 
 Lucas De Marchi <demarchi@kernel.org>,
 =?UTF-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>, 
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>, 
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>, 
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, 
 sebastian.wick@redhat.com, victoria@system76.com, 
 thomas.petazzoni@bootlin.com, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev, 
 =?UTF-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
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
X-Spam-Status: No, score=-13.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_IN_DEF_DKIM_WL
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Oarora, Louis,

On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
<oaroraetimis@gmail.com> wrote:
> I'd like us to start by laying the foundation for VKMS: separate the
> ConfigFS lifetime from the drm_device lifetime. The device owns its
> runtime state, ConfigFS only builds the configuration, and ownership is
> handed over once at the enable boundary.

That is a fair point on avoiding two mutable copies of the same fields.
Having the drm_device be the single owner of runtime state once enabled is
cleaner.

Two questions on how you picture that working with VKMS's runtime paths:

1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
   ConfigFS ABI while the device is enabled, and live EDID swaps plus
   dynamic connector hot-add/remove are core use cases for us. If
   ownership moves to drm_device at enable, would ConfigFS forward those
   stores directly into the running drm_device (guarded by
   drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
   copy, or did you have a different interface in mind?
2. Teardown with an open fd: even with one-time handoff at enable,
   `echo 0 > enabled` or `rmdir` still has to tear down a live device
   while userspace may hold `/dev/dri/cardN` open. Holding a standard
   drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
   drm_dev_put() on disable/rmdir handles that overlap cleanly without
   any custom kref or RCU.

Does forwarding runtime attrs into a drm_dev_get()-referenced device
(instead of keeping two copies) match what you had in mind?

Thanks,
Mark
