Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83226606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 23:14:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KJ5dcTJ2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E026510ED63;
	Sun, 20 Dec 2026 23:14:13 +0000 (UTC)
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com
 [209.85.128.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 288A410E087
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 23:13:53 +0000 (UTC)
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4bba5e17cbeso34019705e9.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 15:13:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797808431; x=1798413231; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
 b=KJ5dcTJ2YuzJI/r5hJC2N4fucyfZvTZ99tgh01X/o413NBx0hUfPWrcJkh5zqrSk51
 dp2BWr3P/G0bdHCT3yoQIj/sQDtOdfsRkZU/51S75uLJQ4JZa6No3PkufHAz0CXP0Kpt
 rrkWvHwsToGcO6ruKsH6GzZpM/Fm90qgzQJ2ZZaLFemCJzEOqBUvoaKo8BMJvBsHftl3
 D0oaRWt6VsVF51bWz7fjQ34pP3ZfnNu0E8eknLGKKuKwIOa2NmysLWDJl9625Y9qiy6P
 PDNiXAZmJbyN1vf3prW5949DqZN4uT9j8QWQoPQZNXvR6tCiId7nPqW/qzObtplpEluI
 4kTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797808431; x=1798413231;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=WS6i4r80lHunVMt3NQnZFfx/+a8gfncXQpln5tPgd6E=;
 b=j1TL3ZpsNPoDPUUf71oh/vnH0rzw4U6DYBz9q96NJZUsf8n5/cjYHnhbj55pP7ETgJ
 sr8lPUPPetpY19PlkoX3gXvqvwPD5/KjxAxW0fDvB8COb5ImHdimiKLV1/Cmy7ldDdLc
 zrfm63TDn0GCjFLyHDuk6/IOtN4Slt1M5coZL3NFLxVzkUEaenCITVKsXTIEHkSiTdbG
 xqXAU1YWxeSd5P9G77EOeuTtY9n7gOhoCHPQQ/3kgMiNiz8SkhMYEJ8mzhe/fcMlOUax
 mOJZUaRFxavAeGQ+KAOXY5zwX74ezmW0j05ZoNDyyiAuOcyTgDP0rCu23l0L3ZxEQY3s
 jXhA==
X-Forwarded-Encrypted: i=1;
 AL+hErGXlBWPqb3FWOBfpDHgrxpXR7xcDWSUEytcfsaJoqc931Hp9ia2idPrLghqhaa1JNz9BMEzPYc57Lg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH0lCuTuL+Rik5pXCDETYOy02WRC1eMfVnr1EP8qn0SHIVhplAX
 29p7XA8dVMzdRvGE2XCD+Z397HimgLjfk/mXpi+9MdDe9Z0Rw4PZTMA9
X-Gm-Gg: AZFdTZc8X3c21r24gM2MIl2j/yXl6CjxxLYSlV+OlLgNEALJ0s9VcQTfsGwlCqNQMlw
 j6c3ciVd9whd24NtMxXR1k4DeaD/TTdQ2hXrF0KTX52KrWKBPqdXW3LWlrLQDuZ5JSpuTE219Ar
 EpDr6g7gtr8uhrCOsyRBapU6q98s/we19Ge28RIbhx3CrKFJEc3J7Jdn8SE5ghgEiaqKnLKV8HD
 MKQF+yVmHa9VlUJ63u7vV73phT32iWVy20xGKPGrtEGKoRhTcIKn5Vz2prAkiZw+sG+lXu1bIo8
 SuUTnST5mmoupIi53hGR2LIAd4gcPT7f4IgJbaJvxBaTItNQdTO17FRcG01yuFOzz6Xy/Oh36kW
 nPzJ9fgYiq0ji4M6QqWEjBiTZClfkFsg07nCfLvaKjTuyqgSbrB0xoqaHaYagJ+O3SrtWd0h0dV
 DkrksVW2cn4+APCcU39OiajJs48GzXkf2iT7iVD3MdeOAj9owfg3phdf/7OL5Rvyw/AjQ1Hhlpx
 AJlQ7+knP4FpxTXvictD70mcQ6d0IE9g+quznsK+ZS2rZy2xpef1KEMYO12n7mkLe43l8A4ZV7d
 GonZFsiqs9kTFwFEY2yJyyRO1OizNzZqjKYWMkLTBLe1Dvwafaz1d7A5v7gXzpWW78HlwoCMZcs
 UV0v2EPZ41X17OUoPvkzYTRNk
X-Received: by 2002:a05:600c:e553:b0:4bd:a312:2136 with SMTP id
 5b1f17b1804b1-4bdb24eef57mr71712665e9.4.1797808431507; 
 Sun, 20 Dec 2026 15:13:51 -0800 (PST)
Received: from debian.tailb81abf.ts.net
 ([2a01:e0a:104a:4d80:14c0:9448:1c38:77df])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4eee19e033bsm12779919f8f.36.2026.12.20.15.13.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 15:13:50 -0800 (PST)
From: Midgy BALON <midgy971@gmail.com>
To: Jiaxing Hu <gahing@gahingwoo.com>
Cc: linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-arm-kernel@lists.infradead.org, linux-rockchip@lists.infradead.org,
 Midgy BALON <midgy971@gmail.com>
Subject: Re: [PATCH v8 12/13] accel: rocket: Return the error when a job of a
 submit fails
Date: Mon, 21 Dec 2026 00:13:50 +0100
Message-Id: <20261220231350.41244-1-midgy971@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20261217.reply-v8-12-sob-2@gahingwoo.com>
References: 
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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

Hi Jiaxing,

sorry for the noise on the earlier revisions (the unthreaded v7 and the early v8 send)
— v9 is properly threaded and versioned.

Thanks for the review — v9 (just sent) reverts 12/13 to your original patch:
authorship is back on you, your Signed-off-by is kept, and the commit message
now correctly notes that drm_gem_lock_reservations() can return -ERESTARTSYS
and that the syscall layer would then replay the already-queued jobs of a
partial batch. Fully avoiding that needs the two-phase submit (prepare and
lock the whole batch before pushing any job, panthor-style), which I left
as a follow-up.

(The v8 -EAGAIN remap was dead code anyway — drm_gem_lock_reservations()
returns -EINTR via ww_mutex_lock_interruptible() — so nothing is lost.)

13/13: noted, thanks.

Kind regards,
Midgy
