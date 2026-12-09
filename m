Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7AF4B606A335
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 12:16:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=nNI2AWg/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7786D10E672;
	Wed,  9 Dec 2026 12:16:50 +0000 (UTC)
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com
 [74.125.82.176])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F51E112261
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 12:16:44 +0000 (UTC)
Received: by mail-dy1-f176.google.com with SMTP id
 5a478bee46e88-387486ad5abso1610519eec.0
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 04:16:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1796818603; x=1797423403; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
 b=nNI2AWg/b91dL+BUCiF+CVmRcGFthjXV+Trvz9SRyZSfThHWV9Ero62U/g5qtt69Oq
 tACrNpg9t0NxjSDi+/U24RxKFcAUu+MUFuN5l6DcyO8u6VhdN2xYmweT8VHvFCIWYDAg
 FIQR6uRfQIW2tyNplCCOPbQqK9v+655Rz14VM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796818603; x=1797423403;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=6rtIfCXYi6Ygm2xt4qXAQGBj02CntSFRH9p7TFaq/nQ=;
 b=zzQBdxsKkCmPvjOKdKp1A5RkCQeLupenuiCIwlrlC+DNgfhmIpTcZxRIfwP6vn0YZU
 Kmi9lwJT9Qnlxx+AXnBQ7d4ZSesap33yGfAMzx7SpwIU2br/Qd+3eY5PSf0sn83sumPC
 0CP5qhvyxE4g/xtgUzIrOgEK9+D8QONNaWG8qm0EIURyEk68+w+4cjF15asFKfebxEz+
 D2/7i8+lxyr7n233YCOlra7EBfMLlr8+23tJiqLOFzkaYYR+WeoQ2YE3EuoGDQjVetOX
 brWCMTW+AeE9bnQQV9auFDMyX1kdle7Wd/I3UPhaQMCtY9slnaUj7ZrYK65eVzTCF6Wn
 DDOA==
X-Forwarded-Encrypted: i=1;
 AL+hErE62YaYmW43PKG2ISxwDrJ4Ld4wjMAz/dV09VfQESDymHny8PfxPuYtTluGH/Dwx3ym+kkDXZGjdhU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHsFdjsyFxr+llXF2q2zHR4Dn5dBnAbU7cykNbFawHoD4sMiP/p
 EOUd+9alUq0KsNEZ+3yNzVsiLk6JFODShkEzdDTPheWeJg67LGCPayqnIY8uQYZxQYI=
X-Gm-Gg: AZFdTZdg2+775m4ot7jTqN3/oHP2um6JdeEz9x9ZNnMhFE+u15dKAkX1A2ckUKfqCor
 srof7znuWW2tnpGuFufpNDSIFsC7VtuynWKDaHJCX9ktdfX2GToeMN8gHh6LJZrZc2cnnukTA1I
 lIMB8IXsylMktZQFv2XnO1x+ovYVx7brBC223YQmFEPuZKK79CejDtwEv6tymaPDyrKQYrKCyT6
 PHdcPKi7ix04K3xTcv70gWjwThMEerfmgctjxwdlJSapUZxaApC4GecBQL6J5zhFUPxkDMFVM1V
 HdD87TDGvHRnjeUqf905vkabJGV5H0gXYmjnUiizc7sm7GSKLFl7KQ2xXWLemtX0QBROfnQbajS
 dvsBpzuN+c2X1YtYL3dQPpAmuvbjM3viEgvXjNSmICU1cJmFcv9NyG3+UG+Hj3axFWblq/GW7PH
 yIGapgrTTz21nvILLhwSm36pLHxCt3yFAE6q6cAozUAwc8ZcG6C/WUMXsyytAxQQGIG6k8G0otp
 jBFqeXhQaC37FoncZnm9COgd8Spw9zWpfSP2/0ZzNsBzebuHcgh9lzkqWe/fDQlQC/VYNkiqGA0
 I76ZUF7w27157mjjmo/YX5Ug911ycRieZvSLKD01z3EA6uUjPMZaJagjf/1lpctCe2W3n/xNDhL
 rEC5iJR+Nuh3N
X-Received: by 2002:a05:7300:c7cb:b0:387:4c27:ccf4 with SMTP id
 5a478bee46e88-389bc42bb82mr2297823eec.4.1796818603276; 
 Wed, 09 Dec 2026 04:16:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389bef23cdbsm7527897eec.4.2026.12.09.04.16.39
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 04:16:42 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Arun Iyengar <aiyengar1990@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Heiko Stuebner <heiko@sntech.de>, Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 Igor Paunovic <royalnet026@gmail.com>, Midgy BALON <midgy971@gmail.com>,
 Jiaxing Hu <gahing@gahingwoo.com>, dri-devel@lists.freedesktop.org,
 linux-rockchip@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 stable@vger.kernel.org
Subject: Re: [PATCH v4 1/7] accel/rocket: Wait for in-flight jobs before
 releasing the file's BOs
Date: Wed,  9 Dec 2026 21:16:16 +0900
Message-ID: <20261209121618.432800-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
References: <20261206-rocket-fixes-v4-0-75a6279bce98@gmail.com>
 <20261206-rocket-fixes-v4-1-75a6279bce98@gmail.com>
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sun, Dec 06, 2026 at 07:17:12AM +0000, Arun Iyengar wrote:
> +static const struct file_operations rocket_accel_driver_fops = {
> +	.owner		= THIS_MODULE,
> +	.open		= accel_open,
> +	.release	= rocket_release,

This conflicts with the fdinfo patch [1], which adds .show_fdinfo to the
same fops. The resolution is trivial, whichever lands second can rebase.

> +	if (rocket_priv->last_job_fence) {
> +		dma_fence_wait(rocket_priv->last_job_fence, false);

run_job() cannot run for this entity once drm_sched_entity_destroy() has
returned, so reading last_job_fence without a lock is fine.

I also ran it on a ROCK 5B+ (RK3588), backported to 7.2: SIGKILL during
MobileNet inference gave 12 job timeouts in 10 kills before, and none in
30 kills with this patch.

Reviewed-by: Sidong Yang <sidong.yang@furiosa.ai>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+

[1] https://lore.kernel.org/r/20261120141225.789350-3-sidong.yang@furiosa.ai

Thanks,
Sidong
