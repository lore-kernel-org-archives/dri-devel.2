Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15B74606A332
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 07:06:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ua2LF4pF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 772FB10E1C8;
	Tue,  1 Dec 2026 07:06:22 +0000 (UTC)
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com
 [74.125.82.170])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E846A10E1C8
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 07:06:15 +0000 (UTC)
Received: by mail-dy1-f170.google.com with SMTP id
 5a478bee46e88-385c497bf94so15636572eec.1
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 23:06:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796108775; x=1796713575; darn=lists.freedesktop.org;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :content-transfer-encoding:mime-version:content-type:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=XzQ0Z1yegShDpTN1iMa0GXN8c1oa/qO6dnNNa0UiiCM=;
 b=ua2LF4pFmHgKDNcVFdHM3tvUdjVUC6a3nnEACGWnhphINSYHnguVR35tO3cq3S1OYl
 0pA0Jt6KXRswufGsWdfgRUAt/8FB5fgXHjuwHzY1O2bkPUxtLXLaLzFdik81W1YpOEa2
 2NPPusgZMY1q1Ec580s+ev6sDqch2QNfMDaFa0Ayh7ewXHeH4lh2bThi+dyvE/TuNxj1
 w6yS3iiDdE2ELAj8BEUexINPYwNjyPgKmlbEAlIajCvZuf6DkKGesu3OsPkBpzsLOnk7
 qKVxo6+f92Jyv/9TeJe2xLUueKa6S4wqUnZ3liUzG+OBXacA0WJAqBZtQfdthySqE+s8
 W/Kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796108775; x=1796713575;
 h=references:in-reply-to:message-id:date:subject:cc:to:from
 :content-transfer-encoding:mime-version:content-type:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XzQ0Z1yegShDpTN1iMa0GXN8c1oa/qO6dnNNa0UiiCM=;
 b=J1rJoZbPCS/5677SQOr+1wQZG702+g8Ql2zW4Tot0BjXr6Io92/4NRruG33Yg18P4T
 fez3tqyG4dbtKcT0M+w59jOFvF7n+UoiheuBo0maxIEUkhmDuKBHwunimVunNk7BlOOQ
 /tzz3k5u9ekjGWhk+Lg0oPtKhJfJXJW2pBIGVGEm1PAQm7Hz/w4wA2amthwNJJ42RGQh
 lnHlwbzpBcCcMe1+6kH/PewdZRCEhs0m6ZygfVqHuKy91JxkK1MwbFBZdIcRLeM0Bg2J
 SxI/ihmHcRRBPHAVzrmrkQBOFliF2rJmm2vYoOa9QiWal5rncJ6/zFo17/uNYo0euGDy
 Zhig==
X-Forwarded-Encrypted: i=1;
 AL+hErGlqLareBaO8ZDbufM40k8A1mOVuSJhPrHE43Ul6kYWeCK9IUNxGaqzgd1dgdeUtT6sYMCd5lvBoVY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+hVLzH7iGXPwchp8ORgmCp5LBhSh4fJOBpX4O9NAjziOHgSeO/
 E3oFrBjpvORi2bwT13fgs7AVdsbmhdIAODAjgZD/A79xGCWhnV4Lvr/3
X-Gm-Gg: AZFdTZeyiunTktqrEhdHQ55caDgzzJ2SOwo6lzd6KAFS8irwpJ3GzasjVHyvQhgZl8X
 UqAuvZ2WtcA9yupZXRU8sDGjwH50XKhRfeOaAbAcqMvV8YlTgaPQliTLxveQ0mk+bXGsf2FlhvE
 regnZhN2l/VNRDPWJNOK2Fygd1XhnN9EMCy0Cr3vJJ/BP1A8vQv7YiKepmSCFtPSZs5p6QonMFb
 49HM3HpPNkfJLM0DHzDqAMihgRJkUroYDmgO23AmzCwSbo6sCBuwNOv5lWG5OuHL1NbBQUqp+1u
 B/9V0bXBkaIoYCJFdB4By03iRYZLGDfPno4U/o+Zxxymsff3o0iYgmje/z/H5SHMbOfganncGqY
 lZuDm8OxltqN4dNpsggwFJ0DYccaX/glkVVK2WPkJk4Zpmt3QrP4dOgsGXoNMGIXFDUaZRlIvgr
 BtSYTAG9ihesyj6ComcbivdKTrJ1vYYnSDNqch0xWhtLFBscdhc7XmbsjRil2Dtm37faD1HpJWz
 fzccBC11VOB2nJw8LpTu+aeVy0JHtcCg//c1PW2HFxivb8XE+FbvrPRzTaLXIi+fHEGn4At+0nZ
 wvwcqzcs+qyTyxNMEIDK1/5x6VGxXWc+9hf0aj+9W7fdOZ16CqWRcUGY22TFa4J3vIUF/U0irUR
 GHxrLPq4poGaZwfK1syhrzmg=
X-Received: by 2002:a05:693c:87cc:20b0:358:3426:d601 with SMTP id
 5a478bee46e88-3856c0d0961mr35220032eec.2.1796108774789; 
 Mon, 30 Nov 2026 23:06:14 -0800 (PST)
Received: from [127.0.1.1] ([74.176.208.23]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38566fdce48sm113188490eec.14.2026.11.30.23.06.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 30 Nov 2026 23:06:14 -0800 (PST)
Content-Type: text/plain; charset="us-ascii"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
From: Yaohan Li <shunsheng1218@gmail.com>
To: Jeff Hugo <jeff.hugo@oss.qualcomm.com>, Oded Gabbay <ogabbay@kernel.org>
Cc: Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 Jacek Lawrynowicz <jacek.lawrynowicz@linux.intel.com>
Subject: Re: [PATCH v2] accel/qaic: drain the control workqueue before the
 device is freed
Date: Tue, 01 Dec 2026 15:06:09 +0800
Message-ID: <179610876957.3115730.6216059274582677194@gmail.com>
In-Reply-To: <7c07a388-c58e-4d8e-8291-31b462d84d00@oss.qualcomm.com>
References: <20261118072448.1259909-1-shunsheng1218@gmail.com>
 <20261119022919.1493567-1-shunsheng1218@gmail.com>
 <7c07a388-c58e-4d8e-8291-31b462d84d00@oss.qualcomm.com>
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
X-Spam-Status: No, score=-2.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Jeff,

Thanks for the review.  I agree the MHI channel remove callback is a
much better place to drain the control response work than the PCI
remove path.

Looking over the rest of the driver, I also missed two related
workqueues in my original analysis: qts_wq and ssr_wq.  Their MHI
remove callbacks currently unprepare the channels without draining
those workqueues, while the workers can still touch qdev and
channel-related state, so those paths need to be checked as well.

Rather than reworking workqueue ownership across the driver, I'd keep
the existing DRM-managed allocation and synchronize the work at each
channel's teardown.  Before sending a revision, though, there is one
ordering detail I need to sort out: qaic_dev_reset_clean_local_state()
can run ahead of MHI channel removal and releases SSR-related state, so
I want to make sure an SSR worker cannot race with that cleanup.

I'll go through the producer shutdown and teardown ordering for all
three queues and keep any follow-up narrowly scoped.  I've only
compile-tested the patch so far and don't have QAIC hardware, so I
don't want to claim hardware validation.

Thanks again for pointing this out,
Yaohan
