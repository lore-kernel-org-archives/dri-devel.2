Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 913F2606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 19 Dec 2026 04:47:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iuq8fdGy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6A5810E47C;
	Sat, 19 Dec 2026 04:47:48 +0000 (UTC)
Received: from mail-wr1-f42.google.com (mail-wr1-f42.google.com
 [209.85.221.42])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C21B010E47C
 for <dri-devel@lists.freedesktop.org>; Sat, 19 Dec 2026 04:47:39 +0000 (UTC)
Received: by mail-wr1-f42.google.com with SMTP id
 ffacd0b85a97d-4ec2f1f8ebcso1633494f8f.1
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:47:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797655658; x=1798260458; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
 b=iuq8fdGy6vI1HfKI7KwGDBDhvEdhAATG0b8qB0R9/eP/0XYb9fdqOHMwFuWWk341vC
 /RilGtq5fVoUzQlPsb+eiRRq9n0P7lQm5TVf+SHPevvuSxl8OTbIk4nTVEj8eoBTFBSI
 ZCt6k0p5ZpkXpj+mMNMdzj9yrqCmw32hN0DmIP6hPhxDbgl6ugTTPeSoPECSiNEBOtiU
 8QEN9bzpD3W3XTQXnFnxiUrYCsp4Y5MvW09cFxOJalPiXqh8QyrhojJbOcqoQxr0AYmo
 UiON3nQ4kQS9zHa/XdqHfqyt+eX7pIH3E0kCLGoprkNzufkmDxupWaKzZou9HgHEfX11
 OwHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797655658; x=1798260458;
 h=content-transfer-encoding:content-disposition:content-type
 :mime-version:references:in-reply-to:message-id:date:subject:cc:to
 :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Za3HSygFKewD4K4f++rbc+60Ji1BxZxnQ76gYsgv9C0=;
 b=iC4SWxjZrw5H17mrPMSxKybc/h0YLrcXQV6e0b6DrttPRxK/P2uAnByeM2z/LHbXoC
 g8B5Bme95hENiMCTz/jg+STDoBq33GMhxHK/e/k3Tt8BOem+WS1ZwkrwweiBbgJCM1/N
 PvcvKkog00zxYdvdXgnTqZV5crKglD+UaHSSmETMllvgURCMaS7yBLQcjB8gpTbFho0B
 VFXe9Oj+bojM6/5XhtlW/GrHLmdVV9r/0yWebfoqfH8Q+EGQxdUNqzpQEzceRqlHJPnW
 aT7JRp03MZNKtmVzVGRXx+BkOj6brBiB93ZIM2DrUaq5Sm3oTlVhqJvtyWRWh6ChHale
 banA==
X-Forwarded-Encrypted: i=1;
 AL+hErGKRFr3az8Tz5KUF7tXs7cY/zxfQ1jhwGbcKJlqd8T2hQ7dnVBk87/XKHe/9KgW9wzqaPCLj1nB9+o=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGzSSOjP/aXzZIUcG9Q3XJxFAgsIMzVsJ+M319wTIRW+ec8scPc
 WyzHEzzIV2b/spL75FN4+SI34r2paGTHgSoqQe2LjFig1Yv38EbkaH+p
X-Gm-Gg: AZFdTZfiArQG6nwPhxOafVBUpsCp2F5Puk7CiE/WSbfKfsTMv240sefCYvYmjUpFtw7
 5kJsEpk/xZoAOrCW1b+JGcFxlxcemNSeNCljhyc54GOZXlO8L5swqG3/Hwl2DihsvvJ/4iOOU1j
 O7dqdIAvYpgrAGKyXLxhI6s8GCbDoksGM970FatL+rq6qTxeY7ZvZg+bdSIbf7f+7koWBy+EzJF
 2aCBC3gzc2Z5N5HXEaKFGJVpVntwaunfPUz+hjm4Ask1I9aDQ5QPeBFtrgO3QGzTTSzRbNiryU9
 /a0xrgMjXQ5cuxT67sAdXPvLNNAZ0ZSuwE73ke20XRgvcWEXgAMV4pXxeTqsIf25PYQdD+PD0Fm
 b4UA+goOESZ1AlaxO5zH1isywkdMD0XvnD5mXCd57oi/e46zqnRG2Cqke2PsCrOd3W6+GWKYCQ9
 2OJT5PESGHeBLQWIelOz55M6L/AQq+BctgA7iV4txh7nX+0shUVOGWidPPTh3IKacso6rqCq3QO
 Tpb/ZKTBR380IUfKV2VZsmlKIiGuckueHZSLYwB18fdc3gWa8eg8bu2wXnZrki4Tgnwf6pHGyCC
 W0J5g9CSMsuV83xt9DfW9QIpMSgo/Pc0YWcKpax9Q+BP799crEG6
X-Received: by 2002:a5d:5f42:0:b0:4eb:ef33:8ff3 with SMTP id
 ffacd0b85a97d-4eee1322fdamr848705f8f.16.1797655657765; 
 Fri, 18 Dec 2026 20:47:37 -0800 (PST)
Received: from ArchOarora ([95.179.249.152]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee4ceb9f6sm1238612f8f.59.2026.12.18.20.47.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 20:47:37 -0800 (PST)
From: Oarora Etimis <oaroraetimis@gmail.com>
To: Mark Yacoub <markyacoub@google.com>,
 Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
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
Date: Sat, 19 Dec 2026 05:47:21 +0100
Message-ID: <ayYItNsuTvvbVrTa@Oarora>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <CAC0gqY5bBbv3drBRraNSBwOpbm7QT2XR-mOz_O8hOaeFqu7JnQ@mail.gmail.com>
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
X-Spam-Status: No, score=-5.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FORGED_GMAIL_RCVD,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Mark, Louis,

On Fri, Dec 18, 2026 at 11:14:50AM -0800, Mark Yacoub wrote:
> Hi Louis,
> 
> On Fri, Dec 18, 2026 at 19:27:49 +0100 Louis Chauvet
> <louis.chauvet@bootlin.com> wrote:
> > This iteration adds a series of configfs fixes. Two or three weeks of
> > locking, RCU, mutex and refcounting work later, I am no longer sure the
> > current approach is the simplest one and I am questioning my sanity.
> >
> > Can someone take a look and tell me if there could be an easier solution?
> 
> We rely heavily on VKMS ConfigFS for Android Cuttlefish display testing, so
> we went through all 42 patches in detail. To answer your cover-letter
> question directly: yes, I think there is a much simpler model that avoids
> the RCU/kref/dev_lock tangle altogether.
> 

I agree with this diagnosis. ConfigFS and drm_device hold independent lifetimes over one shared vkms_config: ConfigFS can delete or modify entries while the device runs, and the DRM side keeps pointers into memory owned by the other lifetime. RCU, kref and dev_lock are consequences of this missing ownership rule, not independent requirements.

> Right now, the complexity comes from sharing a single mutable vkms_config
> across two different lifetimes (ConfigFS until rmdir, vs. drm_device until
> the last userspace fd closes) and storing per-device pointers (->plane,
> ->crtc, ->encoder, ->connector, config->dev) back inside vkms_config.
> Because DRM callbacks read the live config, config->lock ended up inside
> mode_config.mutex, which forced dev_lock, RCU for debugfs, three separate
> krefs, unlinked, and rcu_barrier().
> 
> If we instead snapshot on enable and push runtime updates one way:
> 
> 1. Under one ConfigFS mutex, vkms_create() copies what the running device
>    needs (status, type, a drm_edid_alloc() copy, etc.) into drmm-managed
>    DRM objects (vkms_connector, etc.). After creation, nothing on the DRM
>    side points back into vkms_config, and temporary ->plane/->crtc/
>    ->encoder pointers stay local to vkms_output_init().
> 2. Runtime-mutable attributes (status, edid, edid_enabled) update
>    vkms_config under the ConfigFS mutex, then (if enabled) take
>    dev->mode_config.mutex to copy the new value into vkms_connector, drop
>    the locks, and trigger drm_kms_helper_hotplug_event(). detect() and
>    get_modes() already run under mode_config.mutex, so they need no extra
>    locking.
> 3. Dynamic connectors use DRM's own drm_connector_get()/put() for lifetime
>    (no vkms_config_connector kref).
> 4. Teardown calls drm_dev_unplug() under the ConfigFS mutex and clears
>    config->dev = NULL. Debugfs dumps the device-owned snapshot, never the
>    live ConfigFS struct.
> 
> That leaves a single lock edge (configfs_mutex -> mode_config.mutex) that
> is never reversed, and drops dev_lock, RCU lists, all three krefs,
> unlinked, the encoder snapshot, and rcu_barrier().
>

The snapshot model does not separate the two lifetimes: it keeps two mutable copies of the same state, vkms_config and the DRM objects, synchronized through a write-through path that takes the ConfigFS mutex, then mode_config.mutex, copies the value and triggers hotplug. The DRM back-pointers into vkms_config are gone, but config->dev still points from ConfigFS into the device, rmdir still overlaps an open fd, and the cross-layer lock order remains. This significantly increases the complexity of VKMS.

I'd like us to start by laying the foundation for VKMS: separate the ConfigFS lifetime from the drm_device lifetime. The device owns its runtime state, ConfigFS only builds the configuration, and ownership is handed over once at the enable boundary.

> For splitting the next revision, a 4-part split would make review much
> faster:
>   1. Core DRM helpers (patches 04-11, with the drm_client rotation fix
>      and zpos comparator overflow fix).
>   2. Snapshot-based ConfigFS locking and teardown (replacing 01-03,
>      12-13).
>   3. Static plane and connector ConfigFS attributes (patches 15-36).
>   4. Dynamic connectors and MST PATH (patches 37, 39-42; see the race
>      note on patch 38 about dropping live encoder attach/detach).
> 
> Note that v8 changes a couple of ConfigFS behaviors we will also need to
> adapt userspace for (incremental "+XXXX"/"-*" writes to supported_formats
> and requiring edid_enabled=1 before edid takes effect).
> 
> I gave Reviewed-by on the 6 patches that look ready now (05, 06, 07, 08,
> 11, 31) and left concrete comments on each remaining patch. One disclosure:
> this review was done by static code inspection and checkpatch.pl without a
> live kernel build or KUnit boot yet. Happy to test the split series on
> Cuttlefish once the snapshot and colorspace/EDID fixes are in.
> 
> Thanks,
> Mark

Thanks,
Oarora
