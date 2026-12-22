Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60981606A33D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 02:26:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tKAb5vJS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 878E910EF61;
	Tue, 22 Dec 2026 02:26:48 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 228A810E8D5
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:26:12 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-38aa67866a5so44547eec.2
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 18:26:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797906371; x=1798511171; darn=lists.freedesktop.org;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=We2aeeGwvXF+eF1HMw9CJqVHeiVwOZrao11VSb2AC04=;
 b=tKAb5vJSS6dVb4JMRN4az4g5BeTEfkSu002ymJzlYFFIugB1Ui6BVrpAWuiG1P5zie
 gLsSQGKCt7MF/HGk/x8lXbqJDE6ju6scXrclgFeZjhBRUDho7bjCWgX/kpxHQzXqnsk6
 PMzOEMf+FXuTb/iAzvyXis4svnevmXSnrCl56Xcb39lqVohgncFWYJKTrim2yFjMpgZL
 EWOuysNOetaB9AP889en2s28+FUaSyO1FpwdHTOqQjpu9wHhadLbFkgF6VmGUeuYOiXs
 2fAY1Nlp681YGGpTZtHlwX5DUm5SGK6zEGdGzpQbYxQKHKypj5p/DjOKmEtQZ/FkrLGY
 mdxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797906371; x=1798511171;
 h=mime-version:content-transfer-encoding:content-type:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=We2aeeGwvXF+eF1HMw9CJqVHeiVwOZrao11VSb2AC04=;
 b=xSOotoji3fRNtV1xHnYO72SQNwPcadhj14dtBiYsAJJwfiaUipVPSy0mOm7AdLLTuf
 Nhv6S2XvapsDtkF//PaHdNDSZXUQqo7GBQlP4gc6SnegT30dxT9tIbpVMSUVisOlUMcB
 MpWY0b/33Pc6gItpdGlYHkj+u6OiLW1wDGsVC45F7iTaqyCjLn3vobNKBRO10ZvMAxgS
 tAiCb6mS1n6LaqiHfAktf+CzTnsAgGW45qxWSc2Lpw8fBExv5TgyCcpRv+rK2KWfXEMt
 kuvG/5TZ7Dptjq5UuAQVC9bXTg06HihrunsxzKtGyWWs9Np//dQ7NMp5i2d51gahORmc
 5smA==
X-Forwarded-Encrypted: i=1;
 AL+hErFEGLQNc93rKoWDXrz2N57RuooyBOSuEYACfKj8MiasgIvgi5ll+ieH3BPMr5JUSVaKLb48AecL26w=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHuKoQdcwHQCbxUmyiNANSuxhd4A3TrCfoRVMTAo3tYCVEx7vJI
 8voSs+v+omQ7Ro6SjHkbaWOYD7GnFoVKUAmOovJAny++/ozpY6AHOVnN
X-Gm-Gg: AZFdTZc6bCH/zVc0bsh34xCcg/gqSIL1ppuc0eqD8ei4cOMGYQSFDd5JZ54glJrKyVQ
 EkTbOMeHtWxeqnFO0TZ9VSYbzNEe1VImAO/6vkJkJ7I4ReJtMH1vjCOghP7BdkbPXPwGwXOjd9V
 QAuk9EcwOPyJmZeLxVU+0tJacxF+VPVLekHHeFSGXDldeSi3YIqpeG3VPHeez+uNFXka+YRbaEw
 RQsnf+H5GQ6ndxhF3iv7c/nR1rddretGtWZz9gFhRU9PJmAS2MzjMZQSJDFgsYhr04N8aiwHwQR
 pjcv7WG1O6s96gShqLGS8SqZAtvfZynvdZcwwdMLP5o7eQFIna6FYAPaAZrH4IHPmxlp+KJSAPJ
 l3fuHua57NltQMpSxiMuOv88cgQ5DLqh2RYWnjwD9M3b59vjglquzdd84hGFSVTzy6a0qrKQMu9
 aEfPKRmbCo9+CfVu4w1pnlLLTR8oouDsjcclkda09zQCYUgIMtgZ6ogDm3aFvYzawWFdXtynf0/
 DTloR8f0wobGUCyhiyaEyYOUNmS/cuRjFM5xvrdRvH0b/FStpfAr601SNztxXu4Bld60eC6DISY
 r+OqwyXJxq+O5IvbYnMiIJNr1aOZZEY=
X-Received: by 2002:a05:7301:7309:b0:384:cea9:a109 with SMTP id
 5a478bee46e88-38b14299863mr856110eec.0.1797906371320; 
 Mon, 21 Dec 2026 18:26:11 -0800 (PST)
Received: from localhost.localdomain ([2602:f656:3::4d1])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a9a337c55sm28916438eec.10.2026.12.21.18.26.09
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 18:26:11 -0800 (PST)
From: Li Sheng <wirsbf@gmail.com>
To: Konstantin Sinyuk <ksinyuk@kernel.org>, Koby Elbaz <elbaz.koby@gmail.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH] accel/habanalabs: Fix pointer wraparound in CQ and TS
 offset validation
Date: Tue, 22 Dec 2026 10:26:09 +0800
Message-ID: <179790636982.778303.16046698881374453185@gmail.com>
In-Reply-To: <20261211154449.3721432-1-wirsbf@gmail.com>
References: <20261211154449.3721432-1-wirsbf@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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

Hi Konstantin, Koby, Oded,

Gentle ping on this patch. Please let me know if any changes or
further feedback are needed.

Thanks,
Li Sheng
