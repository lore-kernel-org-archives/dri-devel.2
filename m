Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58766606A31D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 14:46:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g1t6nyeD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C387A10E6DE;
	Sun, 13 Dec 2026 14:46:37 +0000 (UTC)
Received: from mail-yx1-f46.google.com (mail-yx1-f46.google.com
 [74.125.224.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C6F010E6DE
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 14:46:32 +0000 (UTC)
Received: by mail-yx1-f46.google.com with SMTP id
 956f58d0204a3-67be1e468a8so1471534d50.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 06:46:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797173191; cv=none;
 d=google.com; s=arc-20260327;
 b=h2EV+huog0ATv+Sx/IkPtF/DhJxz2VL1cN8j+jZGRIfUfbzzVPaZgQzYSMT9mNaOO7
 mKK0eMUHdawtUqOJQE5SJy1U9sa0/NtFtSsJikslvjrS0rUY965RlZF04cA9rukqL+TZ
 bx9Akoj633zOgC93NnFnis1mPYQgeZtpANClWPqfPethSRP9tWqWvapgRGTo0nKDIKzu
 R344m6aTkf2QCkDru1oA9EqE07M5x+Om4kpcGT1lY35vgoEXgwjXl9kxljHGOh3RDbMo
 Uk8sFgZDce1x9mlRG6yu9UEQFCDwY/BEPaCu7lcURN4f6sOFAyAsF/CbPEd72wJYkpMV
 avTQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:dkim-signature;
 bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
 fh=IX2ng/q0XN1yD5GQUAXPBrneq0CqLfJhk/5fOpARiZg=;
 b=DsT5RxnRb0oAYzBvNp6s/SMHq9IVMjWY2yF7R2bkrG6ECsltTVsRqrEVxuy2MCfROR
 Ba3ej4FPjsAozJF+/+t9GAWrLUSd7ELKR5P2dbNajQ0s46RPvAoeuonJrx7Kbz348rPJ
 26hgT1ru4M5eb9j51+R9F27s0YKI+NL4ieiEtXeWF5wRMEHGbaoJ3rh+5ae+M7mnI3DE
 4mtgKf62uQCUFo7Hqy8VBIZiHmrQ8mWKTJ4vKxHaCr7BaZohUEpUyPcQ2nfBRnO++yc0
 IP5+3Ezj2IdLbfNJ2NJWGmaVjGmh8ubRHwiEyqTMbISP55VecPez4UMfa1WIzYLpfGZ9
 gM/Q==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797173191; x=1797777991; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
 b=g1t6nyeDyqtKSjGRB5Ltd+N8r+uctGS36q6grVjEcHUMkcXLOCHC4WHcevHHwH3WL0
 lvu7ugRCg3rwKbPKm38s7HZUJpx0kRFfTA1Jm3izAMbmnUdGTUbHTG9e3ujCjuwqosCO
 pWPBTwsB+aAGMA2/1n1YqFqqzzvy5lYUpw5e4ELIo88RB8ihiNJueRChNuFN6nIHQ3Yi
 9JdhICcE/bl5OlC05TtrB3T2Xp562LB9qMC7Q9ktIqq8c1ydNpZ+BwKt8VisBb+6jeR2
 j2uL77hgyy2aoTgqoe7160shXrZWA+gPoOrMNpTL1pKq28SAcCxCP8k46uZlXM99kha1
 OOOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797173191; x=1797777991;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=U4birkmte7vv7QxrzBjPpeUYg4BZTFG6ZegS3WIAbbo=;
 b=uBx1h5ioaGCTNTjHyaeA2TWW8no5q8bcFHrki3Xhl/HZ/kXTQO5DMZH4/UBk+GCMOE
 e2I0KC4jtEb5z7g1papR1tIPzQS7IflpeTbSwBFyfkB0ur0mweK1op/R9yhREmjKL583
 jxXR2frU0W7IuUuc77eOVY0r55Ulq0DyQiX7lKkbD27dE/gBUbDH/1rEP9qXWSMAiPXW
 +OrW5uikdMlydOu5AXX+sn2BOXhL3frhwtiGX/SW6BQ6RzOtFk5m4u4tp9dHwdWldeDM
 Gg/d6bSyzMLKlmEhst1mek5RZuXgBFeX1oKh9Xw9nRb2Gk5nODaPApDfX4txyXvxPbS7
 B1sg==
X-Forwarded-Encrypted: i=1;
 AL+hErGMRyOW3hZQ0o+45Z8i9ofpfkKWbjiDAoCIFdjNbL09sP9xh5neR/oOasoqbWYmiR/FwzgX5kDHsVg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGu/C6uAqaTcAluM3+qmERmf2wRJdcf3vn6jLMQycxhmHBJahgc
 48p7QRxQyr5nolo+paq7lYPxHmawNJ5MO89/yZzFj9eCEeX92TGAhLjae22iCquiQGOAV34HPEp
 C6tjczk+WwY47GDN6Ohvplwf6I2oVPAQ=
X-Gm-Gg: AZFdTZcnJMror7eSXxNJ2V4ripqZTOvT4NVdrcmCZUz1lRxnmnpruLOCMgo2vw599MC
 ZCq4NyV3dsSyrKud1rjNe2S/w389z8mVM45mtPZyYNCDBpa6qH7mQCP4P/aTJ/FJAwj0jAPfDQH
 bvi9lyPi90P4Ui32YtchKOjcydIiobA+bOlW0faPlw8nNgszl2Heep7HKvYW22mjemA2Pva+x8X
 tmTYeoJTW9s65enCzS8bqVMc01QTbwx4rI9M7ipPQ9Q1d9kerdEtVLSfEUYRPt9L08g0zrgiIWp
 1qVpCbsqA2yRyFBos322SHOmtv44kv6M9Nnj5aUWVhLdC7Xt2DnLdYCj2OvCDSSVquGWaJMlc52
 Q63XcWWJx4PH/9s6rw7iGS9MIbWc925liyVEdYY3W
X-Received: by 2002:a05:690e:b81:b0:67c:1dca:808 with SMTP id
 956f58d0204a3-680644c8836mr1633830d50.40.1797173191184; Sun, 13 Dec 2026
 06:46:31 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261202100555.3122236-1-gye976@gmail.com>
In-Reply-To: <20261202100555.3122236-1-gye976@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 13 Dec 2026 23:46:20 +0900
X-Gm-Features: Aa3M54rD5eZdthg_2fQ0fAiEL2Ibh9h68roJ3hZwOQD5zpfAWkmAm2wThrhMoj8
Message-ID: <CAKbEznvVxLQ5Hh5RDaDPhnhc7ax=v_i-16wr8yoUbWK-kp71=g@mail.gmail.com>
Subject: Re: [PATCH] accel/rocket: Parallelize independent jobs across cores
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>
Cc: Heiko Stuebner <heiko@sntech.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Tvrtko Ursulin <tursulin@ursulin.net>, Philipp Stanner <phasta@kernel.org>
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

Please ignore this patch series. It causes a performance regression
when multiple clients run concurrently.
Sorry for the noise.

-- 
Thanks,
Gyeyoung
