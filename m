Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6417F606A31F
	for <dri-devel@archiver.kernel.org>; Sun, 27 Dec 2026 09:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=voyyVENG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C16B910E74C;
	Sun, 27 Dec 2026 09:41:13 +0000 (UTC)
Received: from mail-yx1-f48.google.com (mail-yx1-f48.google.com
 [74.125.224.48])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A138610E74C
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 09:41:07 +0000 (UTC)
Received: by mail-yx1-f48.google.com with SMTP id
 956f58d0204a3-68215b119ddso3261321d50.1
 for <dri-devel@lists.freedesktop.org>; Sun, 27 Dec 2026 01:41:07 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798364466; cv=none;
 d=google.com; s=arc-20260327;
 b=jueb9oI4f/gevJw9hfVdCZvZzXAUP4f1N/DJa25wWewyem5gtxeQw438TGlGHBdImf
 hmueRlhyLDnAfr3CwpEjnhCiZShocZRJ1LbaeOGZRykfM1ReRBArSDqX+K9m4lebbAC3
 ClT4b/lldjd3d1LGXwVZGhzQaYcXC5DoPUPf7gq5CjOZKEcCgewkgnHBiurD5V+SEp7B
 7UheEyfPLglVJjdMgIpgt6FIbK281PUOWeJcWFky5Dun6A4rlIWdmS5hTVl6pgeZbo3H
 MQ/htFUvOMuXyQhV5s/CInkOjjO5YugRJNxHlc0AC0buXU3wcoeSFdMPbHQNtA69/J2r
 nhXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
 fh=uWSuY8grGTdQk46AGqhgAyxN7CdYyson/iaND0A6gvw=;
 b=HDUDyUglrFItiG6sVlxwiaBMuqdoF9RQeRGPSrsj9csmR1RhB/mNL1pXhibz/tKd1n
 QXTXu8uIG//u2deNoHeZexSm8xXwXF27VOz7A9K35a451dqJGEwoPx+oZiHYN57HASfk
 MFLRRtDjRwPaOes6pltsFtC/eHI/NYBlViNi3vn5AeE5+obfZhfJrU31TN4DpugUQuZz
 /Rpo2K6uDzlNLMfzVvc8jLgxSZGSjvEgDWrutRcwiHkyZ0kbfWq6NtcBjggo2BBEfMOf
 KVR/9ESIXWGki4HUdBoQfDyWuvBCYwZGJR65UhCOGaqO8cGMo3MkX5vPsBbKWDzWje/q
 PaFg==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798364466; x=1798969266; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
 b=voyyVENGobTPX+g5fxyAB82zEW1jiZGEQiObDm3WZyyB7ENXOBXPRyZ6wTcLg0PUp5
 No/dIN+DD4VyHkePENT/1x8C0+XVfZcSy2VsV5cySyJ6Gx24WP6LOQxYJjKa4BkIMq+P
 Vn4bXBFIfQI1wE4BL90qGrWUyrXKk4sV7M2DkBsJOFt3Rq1C5Wn6G5zw0Xm3awIXbpoS
 fESqW8Ogk+0KxJtEMhgvqMxXox/zR0q4WYN92EtHb1ucgyfKbr1uEliroUmXY1etT0gF
 xQXxROCHttHFzvCsNw5NUfuVQfVshAj8UY4Tbz32QbCIKp4hBHDUnYJqsnYrZupUL8g6
 dTkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798364466; x=1798969266;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=pGbV3eVJCCtVbcfQgOTIHH5mDkD4LR5eI/QyQpGCal0=;
 b=G5QajV5nY3dnYwziBp/Jog/XHgLi+QYHIFHLi7DWKMLLEPJZb+c3v00ocaM0TgzmwX
 CDhiSEgZLFL7xZqMS0PfXhzL3Jb/KrcHkeHLZuYtrpyWrm4G1s0e9Pad0Onp3DckbVmV
 AvQY21z3pKxaAiLXYxu5wNpPscJ3GVrmagC0vRWRRbLRXzgbjU4N7iPyzeHkdI+Ake55
 DB43+L0gS8p7KVAErKFRS7Db8XjGlXE11huMRkElXDp1nBIoH3xjfS9tycM0o2aqP4p+
 vm5pE6pH9NG4ezNQMJ9KFUsAzyVMaSsqvFRbLgzjIQxGmd0X6vwNeBOdOEzb7M8cTUUB
 IrpQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFbP5zyPztsNl2GGNEgw609Ww84oOhO3lWAq4FDOfyonAqJsADT+rwbqpnlGllKa2818gV1lrEQbyM=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFVNhc7VLmm7uPv+zbgb3mUMeSU7/DiJ0StizTUlYmVTqyaJacc
 UcoR/7s22L2hDa26LNinC+RKIzSywOL3+fWYCGRlGvcZBCRi/7vVxaCx3JEQlaGn+AAkFF/VklQ
 QnMlvDvDgO050KCLxx2ahaBl+RAMOtI8=
X-Gm-Gg: AZFdTZemrHx0UHDHtFhT1HMEHfZ9qvZGMCHJBV7rAqgV0jRU4Vuvux2Eo6WJfOXyf2J
 nV/rDXZZM62YLcF5i6GozOYmi9EohgQKx/VelY75X9loZqsat2/NFvDJ0S2IWlRzjCV3dluZEJ5
 Qn1ZEmcD/1KY7lT7oyZDgt2A7ki1miTsnnWQhstetWxncrCgPD/vNxu+exufrGIFDsAI+PRBOA8
 CFs+mPwL8+rfqe+w+bcJBfryUJEkY04EosR/r+xotfRaiFWREnZwtKom/pmcPjRhclU9P+oM7pq
 ebvmVecnUSCXs9ZymPHMMgK4mG8rjW1MOv6XimJN7RtZYb7cSlS6tBZ5zBYorcTiBWCQtksu9nh
 Od6gR/3AoeC+JEHyBFn5x+IzC7im3fLvBF8iL52ssx3TrZbT77l4DlqQNZxJ4
X-Received: by 2002:a05:690e:1186:b0:680:6897:4585 with SMTP id
 956f58d0204a3-6820eb02bf1mr5744261d50.22.1798364466385; Sun, 27 Dec 2026
 01:41:06 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
In-Reply-To: <20261218-rbrue-suez-pvr-pre-reset-lock-v2-0-eb74ddfaa7a7@gmail.com>
From: Gyeyoung Baek <gye976@gmail.com>
Date: Sun, 27 Dec 2026 18:40:55 +0900
X-Gm-Features: Aa3M54r3IWfPJv8095T9iusC1vQYrEPNBKQAjL1eSAlkj4C2jYIDI5RdSEuLS1Q
Message-ID: <CAKbEzntKow+LmHOCjZ_R8Yc=8DKjsRSQpjRY1vw9OYLayHNOcA@mail.gmail.com>
Subject: Re: [PATCH v2 0/4] drm/imagination: Fix deadlocks in the GPU reset
To: Ryan Brue <ryanbrue.dev@gmail.com>
Cc: Alessio Belle <alessio.belle@imgtec.com>, 
 Luigi Santivetti <luigi.santivetti@imgtec.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Sarah Walker <sarah.walker@imgtec.com>,
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Donald Robson <donald.robson@imgtec.com>, imagination@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 stable@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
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

Hi Ryan,

On Sat, Dec 19, 2026 at 2:32=E2=80=AFPM Ryan Brue <ryanbrue.dev@gmail.com> =
wrote:
>
> A GPU hard reset can deadlock with the IRQ thread, with a job submission
> and with the job timeout handler. Patch 1 is preparation: releasing a job
> or a free list takes reset_sem, so it must not happen in the IRQ thread o=
r
> with reset_sem held. Patches 2 to 4 then fix one case each.
>

I was wondering about how resets are handled.

pvr_power_reset() is currently called directly from several places. So
it seems that callers need to know whether calling it there can
deadlock, and code that must not overlap with a reset needs to take a
lock.

Would it make things simpler for the callers if, at some point, we made
this function internal and only exposed a function that requests a reset
on an ordered workqueue? If other work that must not run at the same
time as a reset (e.g. the job timeout handler) also ran on that
workqueue where possible, they could not overlap, so I think the lock
and the counter added in patch 2 would no longer be needed.

Also, are you preparing a new version that addresses Sashiko's comments?
If so, I'll wait for it and test it on my board.


--=20
Thanks,
Gyeyoung
