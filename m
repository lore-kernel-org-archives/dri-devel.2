Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC7EC606A330
	for <dri-devel@archiver.kernel.org>; Sun,  6 Dec 2026 14:25:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKvqXoee
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1488D10E126;
	Sun,  6 Dec 2026 14:25:17 +0000 (UTC)
Received: from mail-yw1-f177.google.com (mail-yw1-f177.google.com
 [209.85.128.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 971DB10E126
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 14:25:11 +0000 (UTC)
Received: by mail-yw1-f177.google.com with SMTP id
 00721157ae682-8b3402105b9so15678807b3.0
 for <dri-devel@lists.freedesktop.org>; Sun, 06 Dec 2026 06:25:11 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796567110; cv=none;
 d=google.com; s=arc-20260327;
 b=sxrdzAcK4wNBnh4WMUgu71B1kHqETJ2y2qAB3Vl0jFxae/jDGdkgzoX9utUHoose2+
 BWHYPpTxT45xkZ324V4dqDsObeZd0SfR8m8ycqhA0iKeDJ99q7psZ6I0U3CV0HUshbx0
 tvcAoRssHXn9mrjB9TLkBi/SYoEWigkGABFGPxhmFCO7x0ug6pis2yPNLIb15hkpSr7U
 OKE6CY/vnnd3JTCI0bQj1t4HhFA/eXi6Bvn/NG5loEJfHogkiCoqUlJioKdFj7/W0U5d
 WgGP8PMp2GIz9/Flz9qQOYBDzM0CyEVGCpxjeiYQQjw0cfYuFMoVn7P05Qmj8LKy7n4e
 Nv2Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
 fh=PzQq2K07WbEqt4c8aOtUnPlXLYhcT+ICJbUYXo6xE5I=;
 b=ctJgKEa+K+BcbmnC9syZClxDKen43UB4O9JuMbve3PoxHpSepups+t6I7DYbC6NtV+
 aO+sNiDmbbEWZPTjQ5q+hD20fJSXNdhS9QWBI+0xlA2RpVxTRXnmOqpq6PtbfZMHl0HY
 hHua6KBrxICm7GmCTK+kjc8SVURQtqTMDph0H6lmxsdhdZezMdAruLq1PKo7eRhDVDsX
 kYH2HZeZey0F9BX7dAwHvsELRR1kSzxJY1tP7r6yylRq8zE7qmSwt8sPJ87Svw3Du/Cp
 KCEYp19/wRduvlPegGg6huYxg3h5Zc/E/epw0vsK9YfnUpucx2314STAtiRUq0OzgbaI
 aG+A==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796567110; x=1797171910; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
 b=oKvqXoeevolk2LFCyf33pYB3zanusKQkndFM32cNt+AHEeNCNwIHYhfxcftYnKT5A+
 2KN3I9gDVEuculeu9OyH9cvj0CJsaAPVqS0BCFXHrby/uMJCgPUo9dHjSegj+WNeANxc
 O2KvtlLEUcJ9CRSwm7Wd8DnfA+JtLpYu1lEfIBv7M+bpPGQoHR2XE9a94qBjjF4Ge+ei
 58w0dkCC2UKURzhVldJI+M9WlXxP4XIYWjgrb5k0K4CtJq0MjJ9sTwTONIrqATFq4sue
 GOMyXyKgzwRFCUa9jr1+4Z5aB7/8Ok6IskeO4IQLyZT9t9zQcSfbGP4PIhWXewR2pyOy
 K48A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796567110; x=1797171910;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=YotOE5yu9Bl75aFlTD9BIqxfSZN3SaGHhDJkQfQPrAM=;
 b=hUrP7jwyiQiKSWhdmhjl2+UtRuhN5WDRgiUUEU7ooI3OmUlfZZrV5Uz7bFMq/80lhv
 Zanji/unayvO5E5zCuI/Mtct24TekueVfP6yoYrk9H7iO+3FBIUV63Mra8nh2SOnGelG
 Zg7ZBNc4wf82yrLEkOVdsjPRVYr9tYzsc1s6dD2SpYAKB5UKkzKGmqWuMTe4C1YMiJZS
 yRieJR4vDKHpu9QluABUBe2pHjnn3EcqBG9rkVPS9D5asbdlX7zi14JgDoI/Xn5QtMv5
 V3YRinRwdG3o+y5d/ncPfqUiSFeW3xqsQnqgO4lyeytoD+EWY3hJdLyDVO7UPmJrasrD
 uoFg==
X-Forwarded-Encrypted: i=1;
 AL+hErE9JImnzLSz+IssWW7IZ9lUOKL8la218ffcPeO2K+l5U1XbWWk9gRDWoblSc2EwyMmkMX5fVz3SK3E=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFI72C3TLdSNUF64XphuHt5RoOLUzd1FbB6HtzC2IbSA8FvEN+i
 VS+2zg2DSCP9W1rpJeuLiCfxOmKyaJ/Kd3WBwycN57raF1msAfqdcqErgq5+8CykHZ1+o2aG/AM
 QsJzM+zqzttVLadIGGu3vNHISmDUvbwE=
X-Gm-Gg: AZFdTZcL58P11o6bBJC+HLy5dtMUmicTwkHRRZikyCH4Iog+mBLAtM1m/mdBh1NEquI
 BZMEv08fQxASLNIMY3tSZybRS1xnJlbQR06SBelZX9YLpF4P64V62p9eXA3eKz+FiiQ2VJTmudb
 0HHruq+8AAY0mlboogsBBwWiUewHwo/ayuEB/6pPf3UXRkybw5V52OJ1cjLqX013UlmtVQRDUU7
 UyCquQ44TpLZgm9AIBfWrj7leE8yoJ56zg7JCBwFiSyAU9GG/kYKhmYZb5Br6ZAnHFevOGd/hGl
 EF7p/mVzS+0/rCcTbie68N0NCnYX+8JKR51b6pU3KjZD93Ieyc8NLZ78aakmlwxA72yUfiKGwXB
 fj/Qgw4r0J6VoT7GC1wkSVBt5TMdwCCkwzlBHnG4o
X-Received: by 2002:a05:690c:450d:b0:8b5:9d75:1855 with SMTP id
 00721157ae682-8b66064a2ebmr30219557b3.28.1796567110238; Sun, 06 Dec 2026
 06:25:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261206-rocket-component-v1-1-57d3585c69fd@gmail.com>
 <20261206134457.15009-1-sidong.yang@furiosa.ai>
In-Reply-To: <20261206134457.15009-1-sidong.yang@furiosa.ai>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 6 Dec 2026 23:24:59 +0900
X-Gm-Features: Aa3M54rRNGBbdQ10_t5h7uYMEr8cXy7xfzfs4FF_bPPd7vanOLfIXlGTb8hZFD4
Message-ID: <CAKbEznv5Jv+9XGMoxJC7w_tGyrgZpX95w-_yV92g1TBj+j2BDA@mail.gmail.com>
Subject: Re: [PATCH RFC] accel/rocket: Use the component framework to
 aggregate the cores
To: Sidong Yang <sidong.yang@furiosa.ai>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Heiko Stuebner <heiko@sntech.de>, 
 Oded Gabbay <ogabbay@kernel.org>, Tvrtko Ursulin <tvrtko.ursulin@igalia.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Sidong,

On Sun, Dec 6, 2026 at 10:45=E2=80=AFPM Sidong Yang <sidong.yang@furiosa.ai=
> wrote:
>
> I ran it on a ROCK 5B+ (RK3588), backported to 7.2. With open() polled
> during module load, no open() saw a core that was still probing, neither
> in 20 plain reloads nor with a delay before drm_sched_init(), and
> inference on the three cores is fine.

Thanks for testing.

> One behaviour change: when the probe of one core fails there is no DRM
> device at all. With 97e48904cbdb ("accel/rocket: number the cores by
> devicetree position, not bind order") from drm-misc-fixes the remaining
> cores work in that case. On top of that commit core->index will also need
> rocket_core_hw_index(), as the bind order skips disabled nodes.

Right, with this RFC, if any core fails to probe, no DRM device is created.
Thanks for pointing it out.

> Arun's "Serialise core probe and removal" [1] closes the same window with
> a mutex over probe, removal and open, and keeps the cores independent.
> That patch alone also passed the same test here.
>
> Tomeu, which direction do you prefer? My patch is only the minimal change
> for [2], I can drop it if one of these goes in.

I'm fine with either direction. If this one is chosen, I'll address
your and Sashiko's comments and send a new version.

--=20
Thanks,
Gyeyoung
