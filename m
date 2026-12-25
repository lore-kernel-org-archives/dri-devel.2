Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAA1E606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 10:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fXA9sogH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 142C510E24E;
	Fri, 25 Dec 2026 10:54:00 +0000 (UTC)
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com
 [209.85.128.181])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8514210E24E
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 10:53:53 +0000 (UTC)
Received: by mail-yw1-f181.google.com with SMTP id
 00721157ae682-8b8f0a24ec2so34183137b3.2
 for <dri-devel@lists.freedesktop.org>; Fri, 25 Dec 2026 02:53:53 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196032; cv=none;
 d=google.com; s=arc-20260327;
 b=cJ5oXPt9SOjLaT7/9/eZOgVIN/fBXuHlz0C4rOhMidpV7lBwhKoo7+NMjy9D477oKk
 +8Kn/ZbSLBOSbuC5dvgbJLPfvo1+NVeJC2K9HGQVhqvyz/UHkMZU/g+fzXoJGPx21zpX
 KKZXHph9ERKuEzxn2AyopHgqrR84iSlFi4P24NoHvnZKn0cpW9j8eLYHWd+pJrbardTv
 3lAEXRcG7vLb119WFe8MtDsM76l9t4AyDhVB4v6tdilFYzdECQw5oGRrWTVGJ7akIKdw
 Yq91q/SLAee8V3nmgQwNQ9ZkqyeGHTZ62sSe/304p0hcTTVxd2It+o7EIggGeVpHxvCu
 3BkQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
 fh=WSwL/puhmk/q9s42EoI6Z9l2fIEzqOyewC0vepmt++E=;
 b=lN0b0TmDBz9lN/nU/iO/AYr+mRLhuOsF2Bx3TRgIl1rQTD0LGD9wV4Ms7uMJAQtLAz
 YNchuSOZ1HPQBlmWMRQ1pFM57WQTZ7eXmrVcXOLittmTLKocCW9QE7H4AxOuRXFc6U9s
 etAXQr6TT58h9lr0m31TGtYVSLqNT/B2V1CgkRiijtmj9V1CcuH8vKbJAel1mkUgpydS
 cAqUmYOwQrQj1tcbHw0wNY8XK+VN8cBcmYuvGYDDUWrOzbGwM31nQP/WDKpnb6cw+HQf
 Ka8AX2Lnysc9Lf0Ov8bcKYTNupNjq+egZltoB8QwlZv+HaITwXwMkWacwpYkYlTskk6B
 FjWA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798196032; x=1798800832; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
 b=fXA9sogHY32BlbF5fM5mTTe1GbFkWetd7n8QQMCuhhFeR+rWtc2jRBT6awYNzBG6qH
 wuqOm6j8ihqGbNeAE5p4vZX/sELD2Q5xRhWHnt/rZYZvqJX4+J++ad/akMK9ydR8bSYd
 DC9+lXBP9jRqvAqFIrE8XyMXVJs/1W7Wo72sHnridU5WygfHR+AhBO+TwjdqJ11GKGOl
 r6pMBNwO0dufs906a9ZQsCqDhpJkvEMHrEjEyrnEhwJ3cTXsfHgsvpIAOmAOoQEY5FgF
 1I/2lORiDDu6NDP6O2F4sYKq+QNPai21oj1bzB3FCnxP1cesUkLQLq9wkKk6LbX2xdK7
 vwhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798196032; x=1798800832;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=28c4KoaGBA00t6pjjIGjSBzFMVqLsSrhB4mwrmayqIQ=;
 b=bGbZXwCqNcC0UeCKUEWXOT1ihKysjhpu0JXvbjUrC1JeZK2AweMkTJCOo0Fakx7xvj
 vemEZU3bjajlFcJ04v97y8l83ZXEBwWuso57RFZA8gX1Gqp27x5rdK1xYslyoyk2iyHl
 dVVeO5weMPkCN+4XL9XgWNSdtBUzEzC/kmU7TnQ4sHjvcG4llt9+NrdLmWhzw2zFn1C5
 QzWA/BBqyZ5BCVOmNLkNrGqfcMW6bpNOVrvuNmsbn5wPtO5KPmGQV7nGqIJokmn/TR1j
 WCBMdNgpOLFodoRxVt7caD0d9yGC/sLpivu8Wwpvr6TycPi6jbDDjhWsmxT6j+DuN+Z7
 /QNA==
X-Forwarded-Encrypted: i=1;
 AL+hErHTja/0zl18dQS9BDKqxKwRsmkNyZonFPU7bgz/nWeGyUTXRlknQqP1huFT4P1ZuOWkfxTriNkVWDU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE6pm9QRvei/iH4Yv6DmJJmqr1z83hni4lVA0fEIrCAsugfbfNa
 xASlKzm35wSAtJMXsMyQJFAEmlnFdYyTccEza1chYgk8R+Jm2TD5yWrbmzJicY3rR6mIMYGh57D
 IPLN4cLZcJu8Gs69cfK/fNEGS3+44das=
X-Gm-Gg: AZFdTZePNyY7/0fU2RPVlERUoi+YT2bvrL/RmdF0gp2Htcsad+QWnl59iOY0YOlN7+p
 1wcQtjTZNBOyJJFpMwpcvoLviPAU0aJSQwQC429iRy8GofPqjebEPNO+WL7IsZd861drHbvql+o
 d2EvuuYR55zenswMcbKUtpcINess6sIFVWawBnjFcIjJCm36umtFHGegMK7mLHeolq1t6Bd7He0
 oA9kdKTZmYe+ZPkUeZZakB8WYH7upC7ixCZyouhjXqw3tXaf3SvLqukrYNLRjs/BXO1yiIgzIb7
 L+6CKL9LpWqF5DMjSN4KYjERBA10UrYDWdrP5IUqeo1xoMGCRMkF99FrfDd1s8JEarQQjiwB202
 6moW5QFxG7NjJ1qT0cgHD7UHylIIjKEKXOlE6E7MqIiCekw5fmakjZYw4zRHe
X-Received: by 2002:a05:690e:130d:b0:682:2f98:ebd8 with SMTP id
 956f58d0204a3-6822f98f248mr1077927d50.18.1798196032136; Fri, 25 Dec 2026
 02:53:52 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261219-pvr-vm-bind-v3-prep-v1-0-fc2a400f9e83@gmail.com>
 <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
In-Reply-To: <067fff96-63b5-4d70-bb57-a721281bc645@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Fri, 25 Dec 2026 19:53:41 +0900
X-Gm-Features: Aa3M54p-G4JlzWoCs5wwGWn7X_eFEmGhXAr0sLnWovt0jP56LGe8cogjOIA6rsw
Message-ID: <CAKbEznuM0kyM_f8q9zArxZGY2FOyt7O+oqwCecFB=gFDAMrR_w@mail.gmail.com>
Subject: Re: [PATCH 0/7] drm/imagination: Fix and consolidate the VM bind paths
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Brendan.King@imgtec.com, airlied@gmail.com, alessio.belle@imgtec.com, 
 arpe1618@gmail.com, christian.koenig@amd.com, donald.robson@imgtec.com, 
 dri-devel@lists.freedesktop.org, imagination@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org, 
 linux-media@vger.kernel.org, luigi.santivetti@imgtec.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org, 
 opensource@mtcoster.net, phasta@kernel.org, sarah.walker@imgtec.com, 
 sashiko-bot@kernel.org, simona@ffwll.ch, sumits@kernel.org, 
 tzimmermann@suse.de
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
X-Spam-Status: No, score=-3.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Ryan,
Thanks for testing.

> One small thing, VM_UNMAP on a range with no mapping went from about
> 27 us to 81 us here. That's a debug kernel and one run, so take it as a
> hint only, but it matches Sashiko's note about the flush on -ENOENT.

Yes, I see two reasons for the slowdown.

One is the unnecessary flush that Sashiko noted: v1 flushes even when
the unmap removed nothing. I'll fix it in v2 to flush only when needed.

The other is allocation. Previously, an unmap with no mapping returned
early, before allocating anything. Now everything is allocated up front,
since run_job() of the upcoming async VM_BIND cannot allocate.

This is an intentional trade-off. Only an unmap that fails anyway pays
extra, so normal use is not affected.


-- 
Thanks,
Gyeyoung
