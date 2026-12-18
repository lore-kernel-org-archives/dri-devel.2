Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 573FD606A33A
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 19:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Rc8j4o/J
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5E4C10F231;
	Fri, 18 Dec 2026 19:17:10 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BB5E1139FE
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 19:16:42 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-560479d5bbfso22929381cf.2
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 11:16:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797621401; cv=none;
 d=google.com; s=arc-20260327;
 b=GR/jVfJuwf1LCsrNpY9S8UEHJHI3TQJANABnblWKG79U/oudkUrzHbCucKeC0agWZV
 u9r9wrVII8G4bOjkpTtkwdxoXFMESbcrmYV7hGcILcCt9Vb0oyGZiELGQvDlQ5IfKUBI
 TmDjiGTkk/BSbaT3/1AtEQ4jJJdyT/O8KNIyLOaQcOoyZgBPZ0EvMFo/IApx/V833iJz
 +6He0K5XHp/1vf2i8fnjab4Jl/tfQ6N7Wo0hNJecHVxvIWLhQAQVldJjdOv+7qQv/WEc
 d0pr1OEB9VA+1gUhZQs4bNExoT6eKb+Rc6Vv/4n15JnhSD0sYjNzEzhA1CfIq2Mhnh8d
 wR7g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:references
 :in-reply-to:dkim-signature;
 bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
 fh=I7gf5uqr+yS2ArZmdrNW8qm9kCgIsk1409DNIOcTJ4A=;
 b=r6LDYqoZkAl6OrCd16dH+tuLzCZyGF+Jm38oZLt2D1XmzIGr1yrQRbBnlSeFHwEkOf
 JAxvfYAX7eXcXnTFqtsFkuDUKtlqVAbmA27mDh6k6bjoKgMzxOOPxlHhcpksOvFSa6BS
 87N0Fx8J6etriseXbM2z976hmE2lLXEZQvkMQ+0N0307mJVhmldMxBABcjROX3OG0ohD
 gdBwvAZ0s5qe4/4z+Fy0BAx1gV03mPzbldNRKLFK3N1KHpt+ww8cqyJgqzKIQbLJDv1R
 S+xhjVowOvZszR+BSC9e/08GRZetK19thmGW9iFqZn9iL5gnXqAm6cVRODX1YCaCXTOC
 /OtA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797621401; x=1798226201;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
 b=Rc8j4o/JYKvTzkKtRjTPyIucp6UH4rxSCZ2A+4bgF5cUiXyxPxTqqP+zUyHJinPM+6
 DX2B2ylX8gS2qhTtFBlLmKhDXDkKDOqXUCfjaIUgMA5W6lsiQKsGalY6yWuo41EWc/aj
 duUFf2gQPA6HDD4T2d/ra/LmBFi321qUBIPH7NHheaV5738SyfPS2MwLaQJASov4bSFG
 ExGVfvb0Qz1uxhs9iR6n6pepe9UiBdHtwt9uX9RPWJ7+VvrqnNbVJ0/rbDq4o8esayul
 odx78wYH3uOuTbbyFh+h6AXo2lMES3wNpr0AbcS3C+atkAByXKDFYuPTCUWwF1OKhwoh
 hAdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797621401; x=1798226201;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :references:in-reply-to:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=ehrY9P9xnB/Pu5Ci+lH3kt7Z5wY1l6cH1KjbPMBzp5c=;
 b=O7FHUGpQhJZh9UO88rbk5lSn1B4nuVQiXL8ze9t/W/HQshUGG9tW71x/oq6t6Jva7b
 i3KBezZE/BzdpsfIY0I1wSNHrNu4Cf9UhCxrILndT2n9C+HBbkEfssCqm4/E67J2xuf5
 RGal7THjwKF93J4Mors4xA+YUQZSB/fBNUvKyD9F+GzG5t3JXIFKCwZMktCnAoPSTOnC
 4Nt8TLEqbWcZjdrf+VxVOy6KcAmWEGPGk75D+H/5HfTEDz2Nkfur9QDlIVmsntOF9wDO
 aye1Z5HSrZgQTfujDCyZACVVCeeaxYEwz8iaDcYg7vzRBXe75q8h4UiDEHtkDa1GsfEE
 O65Q==
X-Forwarded-Encrypted: i=1;
 AL+hErHCZjW/3o0PJIPhYhkL8CibWta2I3H9/rUrZSGOjP+Jfm/+alqOcm+vGK8g1j9Tak9x0iW7dh4Nhgk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFsFXCvGJ8eF18ljlHUfZ9utqPwCfUsOiS26p9BJLwdFcMRPL+8
 fSUovi6hMRWR14+GGnUPVthKlAZghgTAkA1u5xmpW5nUWLWI0/HDVrWgtz+VO7xFgVh9gRcRjt9
 XrqY+q05l4yoPRrXHFoikdtRCGsZBmmc1rcf/9eML
X-Gm-Gg: AZFdTZdpFAon5hK0VzeTs+0y0jm9QvFHd2muXun82kSQWb8C+hR4ux6a0a0/6hCj4ua
 PrT53nKX7sKFpd851ElWgmrsIjNOoONTdt0yd/cemCahy4f/gYYJRsDYnqloPs7BeIfYimJ3rRj
 HeOAR8XBwvuiMn2NIL1OtQNiWvZDWA9Mpvn8+FelQFc4MFU1cRzMK9fLGS04aLKKsF3AIRrCWbP
 oWf5QhxLdHy0FSgEWa2fPZkduma46KpF9dCZxDYavLhQZgoSIgJeL7STBw0YHuEsItSWFTyWnoI
 ujOs8LXJCeUrVEj3R0pJYHLs4w/hguEv0ZV53FU0asbtrNj8hjkrbHv+RRZVZhALq4ZQigh/3D0
 luYKod7kRQHU22w6t2LdbflDIV9WhSWcgiUWx4wocE/D2Xq+zkWwR9UXf2k1C16iYypJsYCV57+
 2ZuHEK0ElYCSk=
X-Received: by 2002:a05:622a:409:b0:560:48fb:8aa with SMTP id
 d75a77b69052e-56050a11ecemr116414731cf.23.1797621400165; Fri, 18 Dec 2026
 11:16:40 -0800 (PST)
Received: from 913411032810 named unknown by gmailapi.google.com with
 HTTPREST; Fri, 18 Dec 2026 11:16:38 -0800
In-Reply-To: <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
References: <20261218-vkms-all-config-v8-0-009c1c59b71a@bootlin.com>
 <20261218-vkms-all-config-v8-16-009c1c59b71a@bootlin.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: Mark Yacoub <markyacoub@google.com>
Date: Fri, 18 Dec 2026 11:16:37 -0800
X-Gm-Features: Aa3M54okMmnvOtS13-XMb_ZxiFDccPNIKJNasa8eJiB_HpduJlzySFqvFTQ4ez8
Message-ID: <CAC0gqY44dN1NmTBKPKsejR6ZHc-zCjUFQ5thYUVOMZ_-qyxZDA@mail.gmail.com>
Subject: Re: [PATCH v8 16/42] drm/vkms: Use plane folder name as plane name
To: Louis Chauvet <louis.chauvet@bootlin.com>
Cc: Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 jose.exposito89@gmail.com, 
 Jonathan Corbet <corbet@lwn.net>, Oarora Etimis <oaroraetimis@gmail.com>, 
 Harry Wentland <harry.wentland@amd.com>, Lucas De Marchi <demarchi@kernel.org>,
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
 Simona Vetter <simona.vetter@ffwll.ch>, llvm@lists.linux.dev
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

Hi Louis,

On Fri, Dec 18, 2026 at 19:28:05 +0100 Louis Chauvet
<louis.chauvet@bootlin.com> wrote:
> +		ret = vkms_config_plane_set_name(plane->config, name, strlen(name));

Under the snapshot design this looks clean. If vkms_config_show() keeps
reading config->planes under RCU without config->lock, note that
vkms_config_create_plane() already appends plane_cfg via
list_add_tail_rcu() before vkms_config_plane_set_name() runs here, which
exposes the name update race noted on patch 15.

Happy to add Reviewed-by once that lifetime model is settled.

Thanks,
Mark
