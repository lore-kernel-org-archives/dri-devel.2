Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AB044606A32F
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 08:38:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IXMtZZrK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EC1B310EBB6;
	Sat, 19 Dec 2026 08:38:11 +0000 (UTC)
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com
 [209.85.128.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8A4EB10E108
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 08:38:05 +0000 (UTC)
Received: by mail-wm1-f53.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so23445385e9.2
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 00:38:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797669483; x=1798274283; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
 b=IXMtZZrKrrk+Qalj1ZsPA6I7AJYvRL+OUWLGIn3JVOBqpEo59aSMhM2EZ8W51EsT1/
 98S53cEFNDDfLrvi9a6m3UppIDPC4BshIb7fCVJ94e7onJodz38EO+/Etu6g+53wcnVH
 X6pfVZGOXTUGNb4uQx73wTXZUfBsY5le180yKSpakXP4B8yKkN5guvA4IBqj+2oxY3jz
 eG4Q032CoWYqVm7rU9AQTQbL76JQVLpLJfhUXvD83Y3H7TAIVb/b8WHuKziwzOsQMkka
 WBhCh6izRSUkzBv1P+DSSWyBMEAT/bzxdZEUfh9ZxXrs3SE2uAzaqrQNbIVxntwDDhyL
 /aSQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797669483; x=1798274283;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6Sm9Qh4t8oYvm32bM9bvMSMGmcbzb4c5TeSZcs1RXak=;
 b=km4siCAS45TNmGkYnT17yUK0n0VMsVD2I9Rp6+e+itvuOo0kjkmbv9VEyHjdW2bNNb
 0Q9ENem+mx76nE6leJQLVHr8R3HwqYMKqT+MDvqXk0BLh8TL20lGHdBfQ8meiWR++XrB
 zDdCqoRY4+uL7ZZbx0lPDzNmGuOkW0tS/FJlPQqj/lB1z2PPRwgeYTZrkQ0LBbu/UzNa
 OqiJXl6uNMDhySW5ruT6c2UY7le2d0aJ1mmfGXWijbpgDlUumqo5aJOeRNcQ9uRgM1g+
 tWdtmxzJ+R/cORtPniuaCL4eflXduZuuIbRpiiF89FSEEx4J8ce6oYaz9gx71UXyhuQs
 Ieeg==
X-Forwarded-Encrypted: i=1;
 AL+hErH9gDwPRhJDPFjJGYHC6GeQ/DrHHgRjmlR5fwVfHNw/kQNgJU85q/3KExrHzN10+6lKuYIyEfrb9Ss=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhLfY/OyG3uEblRdGHdI60JAIBjbsd2e5m9vLOb2uRtxYxYHpb
 6FwT7yUSjCIW24GM4/NljkoEsIBDiESzPIgV9DZAotuaygV1BSwInvjW
X-Gm-Gg: AZFdTZecT9C2RNvbUGgb0KaiueluoTbeTfgooHt38iWH58iTGJZCJU3V4VDmwmOwfUr
 CflYORk4a/WTR9mRY7y1AHQMPp3gRXXAStFXWBfv+J1xzvIOO0O/COX5AjkYroXi6P3slOfp++X
 9Ob96Qm0guvf1oyqwapf5V2HQ75JpC+s1nv5OJKjPKGCZfVEwpZC7MRetB15XGOxzgG6zoIYvYj
 IBxtvlbipzvnz5cwaShxecnUPy5HtzgsgzSrvvCb4fT0N4fel4m47t51MzseBSdwH0Ns294U3R2
 LNETc9LJ0o8ju+dkt5De7LwRMJGkJelbTJ9ZWUZpYaVqqnK4kOzbc1SGj7ZRvVqk51aSlFTGG5p
 w/0TqmZkiQces5D+Csr9bxXQyF2HNFN/uESyecvgBFfXkfkIxuw0aDHMDABNoKNnWDJDA22xa+G
 ef4Jn3MDaxOtkdyW++7BVXNNUMe2owGiDg9Ns5ldlJZzfxtEev4xfuM0Kgo6STrZkPEWiYm2a+y
 mavvTF7G4VYjcdYTjnsxKqFmFtDiQlBjMABuR+gYcDLhTXQQ4F9UK09nuOdj3lq0FDO+DKnLGeM
 YBW0o1XeTEv06T4qWGHcLBQ+9/GVm5PW+h+TsiuaRg6ea6zYbNEn
X-Received: by 2002:a05:600c:4e53:b0:4bd:94ff:c1e3 with SMTP id
 5b1f17b1804b1-4bdb28dae42mr13051605e9.32.1797669482661; 
 Sat, 19 Dec 2026 00:38:02 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bda37132a1sm94826405e9.2.2026.12.19.00.37.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 19 Dec 2026 00:38:01 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>
Cc: Louis Chauvet <louis.chauvet@bootlin.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, Jonathan Corbet <corbet@lwn.net>,
 Harry Wentland <harry.wentland@amd.com>,
 Lucas De Marchi <demarchi@kernel.org>,
 Ville =?utf-8?B?U3lyasOkbMOk?= <ville.syrjala@linux.intel.com>,
 Randy Dunlap <rdunlap@infradead.org>,
 Nick Desaulniers <ndesaulniers@google.com>,
 Shuah Khan <skhan@linuxfoundation.org>, Miguel Ojeda <ojeda@kernel.org>,
 Nathan Chancellor <nathan@kernel.org>,
 Nick Desaulniers <nick.desaulniers+lkml@gmail.com>,
 Bill Wendling <morbo@google.com>, Justin Stitt <justinstitt@google.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Kory Maincent <kory.maincent@bootlin.com>, sebastian.wick@redhat.com,
 victoria@system76.com, thomas.petazzoni@bootlin.com,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 linux-doc@vger.kernel.org, Simona Vetter <simona.vetter@ffwll.ch>,
 llvm@lists.linux.dev,
 =?utf-8?B?Sm9zw6kgRXhww7NzaXRv?= <jose.exposito@redhat.com>
Subject: Re: [PATCH v8 00/42] VKMS: Fix ConfigFS and introduce multiple
 configFS attributes
Date: Sat, 19 Dec 2026 09:37:51 +0100
Message-ID: <ayY-W-aasU11IsyI@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
 <ayYItNsuTvvbVrTa@Oarora>
 <CAC0gqY5AUXtXh1SJDoc=E9roeHQbY67o6hFUTotVG=6=rQoBQw@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:24:42PM -0800, Mark Yacoub wrote:
> Hi Oarora, Louis,
> 
> On Sat, Dec 19, 2026 at 05:47:21 +0100 Oarora Etimis
> <oaroraetimis@gmail.com> wrote:
> > I'd like us to start by laying the foundation for VKMS: separate the
> > ConfigFS lifetime from the drm_device lifetime. The device owns its
> > runtime state, ConfigFS only builds the configuration, and ownership is
> > handed over once at the enable boundary.
> 
> That is a fair point on avoiding two mutable copies of the same fields.
> Having the drm_device be the single owner of runtime state once enabled is
> cleaner.
> 
> Two questions on how you picture that working with VKMS's runtime paths:
> 
> 1. Runtime ConfigFS updates: `connectors/<c>/status` is already upstream
>    ConfigFS ABI while the device is enabled, and live EDID swaps plus
>    dynamic connector hot-add/remove are core use cases for us. If
>    ownership moves to drm_device at enable, would ConfigFS forward those
>    stores directly into the running drm_device (guarded by
>    drm_dev_enter()/drm_dev_exit()) without keeping a duplicate runtime
>    copy, or did you have a different interface in mind?
> 2. Teardown with an open fd: even with one-time handoff at enable,
>    `echo 0 > enabled` or `rmdir` still has to tear down a live device
>    while userspace may hold `/dev/dri/cardN` open. Holding a standard
>    drm_dev_get() reference from ConfigFS and calling drm_dev_unplug() +
>    drm_dev_put() on disable/rmdir handles that overlap cleanly without
>    any custom kref or RCU.
> 
> Does forwarding runtime attrs into a drm_dev_get()-referenced device
> (instead of keeping two copies) match what you had in mind?
> 

I agree with this!

ConfigFS becomes the command interface and the drm_device owns the single copy of runtime state. Runtime stores forward into device-owned state guarded by drm_dev_enter() / drm_dev_exit(). Teardown uses the standard ConfigFS-held drm_dev_get() reference with drm_dev_unplug() + drm_dev_put() on disable/rmdir, so open fds keep the device alive without a custom kref or RCU.

One refinement: the attribute classes are different and cannot share one handler. Construction-time attributes (plane topology, encoder topology, static connector configuration) determine how the device is created and return -EBUSY while enabled, the same pattern the XE configfs attributes use once the driver is bound. Runtime attributes (connector status, EDID, dynamic connector state) describe the device's current state and remain writable while enabled.

How each runtime attribute is locked, when hotplug is sent, and how the existing faux_device/devres teardown maps onto the final drm_dev_put() are open implementation questions for the series; Louis knows the current code best.

> Thanks,
> Mark

Thanks,
Oarora
