Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DE2D606A31F
	for <dri-devel@archiver.kernel.org>; Fri,  1 Jan 2027 15:45:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LHHmZ0vO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4F1510E529;
	Fri,  1 Jan 2027 15:45:42 +0000 (UTC)
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com
 [74.125.82.175])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4DCD910E045
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 15:45:36 +0000 (UTC)
Received: by mail-dy1-f175.google.com with SMTP id
 5a478bee46e88-38aa42d64daso14838470eec.0
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 07:45:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798818335; x=1799423135; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=GYhlNqMSCpbueLEBNyYQ7r1ZTSB+131vsl1s3RH21uU=;
 b=LHHmZ0vOvJhKcpDmr1+pNvSKlp0SgivB8xhLe2Jeofry+ynP0yrANCmmGUBHtuDaHS
 sdKJrgBZ/4JW9CfUlLL23TOiUNuGzRFl0AzkR3hwQUZddTVn9GUiioVfOpcOAi+qULMo
 Yq4UMeQnZPhJm0hWfddhd1QOsansYxDMy82TmAqL3zNneeZCTx+o4Dk1WLPKHrnXAQgO
 4M04ApYBb0Vp0x5hcvB7X1PTTAHi4RwIlDquxsf9MnmL4qrsc1VCLAGuCT4YxJm0lj30
 P2ggrqCf698QUzkZCM7t337ysv8CBnqafkqv9fAyUZHmxgrfeka6tmi2Li3iHcLxV5cS
 TiGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798818335; x=1799423135;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=GYhlNqMSCpbueLEBNyYQ7r1ZTSB+131vsl1s3RH21uU=;
 b=l7g9J/znNfbprRaQ2tMDcYRzGbf6eSEilS33sddcPr05EdMeFGAhLvKgBSM96fhC7r
 wEof1LUprJEWEdEaQhlU4GUfGTKGacdbpd5ldxzldjlBRzs30UbmsCpTybZWDxEApiRE
 Y58hKH/TxfRXq8mJZQBwAXB+JJ1xgqxzOMHmE30ozo1TJ5daQl4J9/nsIFRtgP6TT1Rp
 GRE0lkq+ncrj2hvYlFyqiT1n+Oc2vqI9JzkVWTb1I1f78k+u9dEVR9wWgqMBBhF2wO0D
 CmaNa1xtylX/GaxzHVosfuTe6uTYNbGmztc35Xpg5IK/WFrTxOsi/feKnh4BYSXvDMQO
 plOw==
X-Forwarded-Encrypted: i=1;
 AL+hErFpTCMsUjPixOVqF61itaO4NI887UzNHdF1IBfvF/mxIGZg8X5uc4iyyUT1+Mskxp7s6q4DCNBmFfA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHhwHBgXu+b2xZKrbmfQ7pSjURzbibq/gjlZkEELktRwyN3l4Pq
 z1PkaENIXqFJh1NUHjqpYyFbA3y/pqlG03SSMNlV33ltTmoEkDcRnevNbNwV
X-Gm-Gg: AZFdTZdHbPEdvy2HblmjWxT7MYXVFpf9v3p4sit81ccaewVReST0AAeSFKlVh1qUakd
 iO80hlc6QtlzhMrnRyoa8RrzkuS20pHGvV4ET3+Nfix2+oqljrejAHSAXFvuD/ss/AoIwwWC1Vy
 IbHdhdnSSjIn9C2i3pGfbqvrkAQSOGQhYqJ0Dof0avee03HuSbcUm0Hcl+jB8BvlF+WxRZvGFPG
 eJ6p4rhnkkssXM1iiYVda7XG+rATW9O0gqb/d8RZ9kEqCL5kvVSQF32DYsxXWcorpQs/Q3RY9Bj
 SNIcREw0KRLmb8dKURgiqwFwXMDX4pBXvt37i2bKJApyW1VLTgKEUHZblI8lADJ/bYeFUln0ANj
 GIZihRFb9vS2gmU2fh+ltMTx+b1hOgzv9br4XVKP2PShYkSItlfkaLeoCyIpWznIkGZh/UEzTC9
 pPr+SpLHraR6QaJGHu+tbePouui+8JIGqfXDRQLnkYaNCoXIElsWXdQQvP5EyTIzNiqa5oP3v7o
 2Z0oMSGUNdxasOPevKWPtqHbY8ZDzgA0eOD27bUiJh6Es53tLX88XiGAfDl1dJTmm1dv8CxhIN1
 6eA3MDbqUlYktw02fhMuVIxxVbVy5RFSKDzz7k4d0q5uu3mOQsJWGYG/mpRRqw==
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-38b27835666mr48174807eec.25.1798818335340; 
 Fri, 01 Jan 2027 07:45:35 -0800 (PST)
Received: from CONGTHANH ([2001:ee0:8202:a50d:9dc4:e2c:3c5a:e940])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d0f373596sm103855842eec.16.2027.01.01.07.45.33
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 01 Jan 2027 07:45:34 -0800 (PST)
From: Nguyen Cong Thanh <congthanh.ml.2509@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: robh@kernel.org,
	tomeu@tomeuvizoso.net,
	dri-devel@lists.freedesktop.org
Subject: Re: [PATCH v2 1/2] accel: ethosu: Fix race between job timeout and
 completion
Date: Fri,  1 Jan 2027 22:45:28 +0700
Message-ID: <20270101154528.696486-1-congthanh.ml.2509@gmail.com>
X-Mailer: git-send-email 2.51.0.windows.2
In-Reply-To: <sashiko-outbox-294824@kernel.org>
References: <20270101152414.685388-1-congthanh.ml.2509@gmail.com>
 <20270101152414.685388-2-congthanh.ml.2509@gmail.com>
 <sashiko-outbox-294824@kernel.org>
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, 01 Jan 2027 15:37:58 +0000, sashiko-bot@kernel.org wrote:
> [Severity: High]
> Can leaving dev->irq enabled after synchronize_irq() still allow a late IRQ
> to perform unclocked MMIO during pm_runtime_force_suspend()?

This race is not new: the current code also power cycles the NPU with the
IRQ enabled. Patch 2 avoids the power cycle unless the soft reset fails.

Disabling the IRQ is what v1 did, and it led to the enable_irq() issue you
reported there.
