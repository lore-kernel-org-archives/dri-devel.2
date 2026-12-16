Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7A50606A32E
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:26:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Z/ysv8s3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 02FBB112525;
	Wed, 16 Dec 2026 08:26:48 +0000 (UTC)
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com
 [209.85.214.178])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 13748112525
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:26:42 +0000 (UTC)
Received: by mail-pl1-f178.google.com with SMTP id
 d9443c01a7336-2f1d18fbb98so13068135ad.3
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:26:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797409601; x=1798014401; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wznrx+BVf27tUyGRG4ZoWd7v7cohLEZW9tZQSW7G/SA=;
 b=Z/ysv8s3qseuBC6PBTnQ3Gy/7ZcxymxYB4GC1mptAuXbkrixt9Y4He2SkIR0n4T27b
 XaS03l1fdmz/YqtbwW68+y3H2a7Hy5urDL/nP7DLi593xEg8nKmQdqEvKOiTTfBg/b35
 mIdVzegbJm/kvAj6k5MhGaaiCGpWRpgqovA5deglAAWXku24MOvKSvqO0TnaFnbQ/pow
 uIP7nqdReRYWnDyWdxENFc7+zdm4yhdvStJfMPGFDvEIG+p5bivvtn6p+auerWCm8eeb
 A64iYLRCLAvhFqnvHJJNJ/fhnyvr45pqP5k6iQuvC90x7osC88ZGfikcweyqaDs9o66T
 DdIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797409601; x=1798014401;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wznrx+BVf27tUyGRG4ZoWd7v7cohLEZW9tZQSW7G/SA=;
 b=yusp91bUiN1OiWDhBlCRFKB1S6gHI4zAZB4vBXH4bgFTacEFRi1R1APy8cpQ5BGuMS
 tDQLyCMzLhshBdnVhwwwfIZKmpO7RiwL8OxizLWGlqffipVv5pPngWZPXCvb43Ec587Z
 grvzTLkf4Kz5sagNI+EhrYQhu6k0ZJhyJHA3rC9zrWmHgZf0wi/5bGJh4JGAadVuTvkS
 Uj6d55YlYQA17lWa1Vk0yjzR8Kam2+IFkPdX1PCKdRsETy7JCClgZ/cJvWm4GHw9M83l
 41hILFMQLkafdvieG/6Pg7b0V0JbaGCoNQBFxej6b2wqDaFmvGe9gzqa6/6BWxRnenFa
 A1MA==
X-Forwarded-Encrypted: i=1;
 AL+hErHc4uBVXZu/CThQa8e4ZZLzlLu5DY7U3EG61lgTST/ltvpa4jGHy5LI0mu3edryBneYfuroWoh8FrU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG9PvrOP83zOimi2WzkMHYVbLVhI2i7ndRFxfHUZurSJdc3JA+0
 90SlACrbY217n0Ai1Rmnzj63YV7TvU7MNW7u9BCQvcmXzFGF25ohHDyPWGg91kjKcR91LQ==
X-Gm-Gg: AZFdTZdwAaZ59jqMnZRnf3pjw9RgOBichML4A8seHBc/UMsTEozfhxKm3Ebz5pGDmWV
 x0LH7qiiAeul+dWvH5v1reAehsz3kcPEa6yww3fyG364k0czQ8oUTxM/T8CQONyvIbEOFNuTgTv
 LHC5zALtRdyI3Tyx95uKnI2NWOR+yWwGLYO0ikDGZhmOQFQYObjHQanP4lLqWZKWXeywUMgUBUy
 pm8OkwDIY/43YlQv2cstT34S6SzVDOiv+VQtNzfAy6TzPZUI8zfLKqiiwX4VvrdJihqFBNw/AEu
 tXLDRTVIEkxNuYvXa84DWYizlSd5rlgOFINTAtpijqp9uuI9MPb/QFYpVHqf7E722RaVrPuTTjz
 9GGJvLfw7H0LTdY71v2IyXkwkS/Mir9C62oGe808kYQShMR6id1GwAQjNyiycI3HfndyBLh6iCz
 LNXvDtL3H5spB81qcqHD3Oac/uuB1R3wnwYIVHbdj2Pn19IyvDlAUtWZu+TCjjieRrr0YDGhabx
 1bV1Xllws9grwfSRJqdQWkFlAZ5ReD4Q5cgEUUM8klYLLWzFbZ4l9RzgzGj9Tjcv5hzBvRmdoBO
 iQp3uOqhh6E4Abu7LzTIuMGlnHt4XEs+N5GMQvUd2J6yxk3vC0JVmiISG+wmMU/oBf9Db1+Sbac
 ZSUtQVPGYnf6jgIBTQS1lOLEX
X-Received: by 2002:a17:903:19e7:b0:2f1:7129:3222 with SMTP id
 d9443c01a7336-2f52129fc8emr13518125ad.62.1797409601462; 
 Wed, 16 Dec 2026 00:26:41 -0800 (PST)
Received: from localhost.localdomain ([103.150.184.35])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f509b9cac2sm40043065ad.50.2026.12.16.00.26.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Wed, 16 Dec 2026 00:26:41 -0800 (PST)
From: Liu Zhenlong <dragonliu2018@gmail.com>
To: karol.wachowski@linux.intel.com
Cc: andrzej.kacprowski@linux.intel.com, dragonliu2018@gmail.com,
 dri-devel@lists.freedesktop.org, ogabbay@kernel.org
Subject: Re: [PATCH] accel/ivpu: Drop redundant XArray lookup in
 ivpu_job_signal()
Date: Wed, 16 Dec 2026 16:26:27 +0800
Message-ID: <20261216082627.67763-1-dragonliu2018@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <f717a793-3f63-498a-915b-33e5c0ad9619@linux.intel.com>
References: <f717a793-3f63-498a-915b-33e5c0ad9619@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

On 16-Dec-26 8:32, Karol Wachowski wrote:
> BTW, I couldn't find your original submission on lore.kernel.org.
> Could you please check whether it was held for moderation or rejected by
> the mailing list?

Thanks for the review. I was not subscribed to dri-devel when I sent
it, so the list copy never reached the archive; I received no rejection
notice, so I assume it was held for moderation. I have subscribed now
and resent the patch to the list as a new thread, with your Reviewed-by
added:

https://lore.kernel.org/all/20261216082047.55680-1-dragonliu2018@gmail.com/

The only change is the Reviewed-by tag.
