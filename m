Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24C9C606A681
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 16:52:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=c5dQEnxv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 816A410E8DE;
	Thu, 10 Dec 2026 16:52:47 +0000 (UTC)
Received: from mail-dl1-f52.google.com (mail-dl1-f52.google.com [74.125.82.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A4B310E8DE
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 16:52:41 +0000 (UTC)
Received: by mail-dl1-f52.google.com with SMTP id
 a92af1059eb24-1b5adf7eacdso144931c88.1
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 08:52:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=linaro.org; s=google; t=1796921561; x=1797526361; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
 b=c5dQEnxvPsrXCIle1pW7YYMM0m/XPkfhRpUpyksKWl4le097Ez0h5IlZL3/sqqlGDx
 tykEm3oU6DP9l+gZsgNg34Jljdqa5O4BrBH6R+fmtD5on9KhZQEeB32jc6KhG812K1dy
 cWUoxM9yHP2nBvCYbjfgcpXca/cetQphDah40CzytfP4h5WQbA0gF11AlJS/yI64ZlMz
 0H9ot+ZIqxHZh/z6JDy/AqXw7A+wDa26aFKm/7yd6TR2sxfxbW+LLKNLyOpZznb+Zas1
 7zEXf/ayxO0SpaqyXfVvY5kCgpKj44dPhMn5Nhwlx2KqhTj9Ki5omC4PUWj2/MCCVher
 rLyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796921561; x=1797526361;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nnZVKAM9L1Gx2JU63hFzM09NnuJdOHhctBepu0M9M7I=;
 b=2a4iDAWcFo5TOZ/nr0VhJxiA3iOVsSRkMhyqz325txSFfq5xzScny/pShFeUMliP7r
 1sBHZNatXpnyt4jzzEAH0m50t6KGpfNwmoQd13J5uC98S/ccy9/7LRg+hJNh6QIeqlEH
 hcmdv0AhdanL2NYcXaeTjQ7vKlkkYv158JljOx0jF6prIr2Z+R5gzTpqQbUjMrCFdd2Y
 hUX6p7demPixmymR+wjdcPUepkREhxZQxtHFUgwXGRnGRvZjnlp4UElmtE7aBSt7IQAM
 l8rdIfAhegoklpi+3Nj2+/ULogmocczEqnBavb7o8ZiY39ouTnZ3ExjAsk7oXqHjYlcP
 Xhew==
X-Forwarded-Encrypted: i=1;
 AL+hErGYUzT2HUqEeeyDxoC4opobk2VmfiSDr4dh29qbT2x+B6i/+HXAyhW8z/0HT3VXHLTXuAjLxSGtQIA=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8Dv2kZd87ovpEMSANLhEFVt1Im121CFQVhTq4wlDn6U98v1YFx
 ZtVb+6cjUjvXb8vXFB09VRKrey6kVfSgnnEAGJ1arlT+B+tk/kqDyDwfFBceec3wbo4=
X-Gm-Gg: AZFdTZe7Ai+UELC/vbNyrnYL12PqoW7/TI3NBV1dPJmEdRKcXH47yRpDQQ8djY32xGB
 ItBHJtDqwV//NOPbSaP+/fXnbpCNR3aN7eGKDFPYAKjWEViB6slyFkgbvVzx/3cqjAdJBUHJ64e
 1deRSUJ0RE2yYJYGR3a7adx+XUDplswOEV6PhEAJauTZ+S1IQ3OoCuvxZI/+fJYvD/Ns9Ysr3Ib
 qEzAAMZ0X9ptj+s5N1txPKO9FxT19oTE0O+devL1UQozcity2BNwNP6gmW58Wu0lo+a6ryjLA2Q
 O+zNPoaA/5q//HhpSzDHxNy4JyZxE7aHiLHbWOVTBrQc04g8mn0CHeLDjLPUbozWJWoKP+Qsms8
 YEQV+glahkWGoVA/134SJwsKQThjEuj9znkyZ8n2CdfzHlOub7OTanE4PpzsR1FPWRcNEXQbsfo
 nWiXPxY7+nBE3YWvJGZoxpYK/BmIUStUm4VtTrhfQBAdqO8sSaeq171lh6sTNKCdI/YiPwqIogD
 KV+KJdQrszkRLusOadfVK3rBjJIPEkqAeHCaT3+rc5SNuaGAbKFpTJMLuWr3ZTEQqW+oznEp28e
 ZsPm1laLgXeBTeehUUG4Tc+W5R2ck54zux7lW6GRcgEERA9C/aGK
X-Received: by 2002:a05:7022:ec86:b0:1b4:e533:ff50 with SMTP id
 a92af1059eb24-1b614e02728mr187719c88.40.1796921560337; 
 Thu, 10 Dec 2026 08:52:40 -0800 (PST)
Received: from nagraj.tail8a2ac.ts.net
 ([2401:4900:894c:e10f:3b44:3f7a:4fad:eddf])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b614b11af1sm627888c88.1.2026.12.10.08.52.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 08:52:39 -0800 (PST)
From: Sumit Semwal <sumit.semwal@linaro.org>
To: christian.koenig@amd.com
Cc: phasta@kernel.org, akpm@linux-foundation.org, kuba@kernel.org,
 sumits@kernel.org, linux-media@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Sumit Semwal <sumit.semwal@linaro.org>
Subject: [PATCH 0/2] Update Sumit Semwal's email address
Date: Thu, 10 Dec 2026 22:22:25 +0530
Message-ID: <20261210165228.111290-1-sumit.semwal@linaro.org>
X-Mailer: git-send-email 2.53.0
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
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

I am moving into a new role outside Linaro, so my Linaro email ID
will stop working soon.

Update .mailmap and MAINTAINERS to point to my @kernel.org address.
While at it, remove myself from the couple of areas that are not of
my interest anymore.

I think we can take these via the drm-misc tree.

Sumit Semwal (2):
  mailmap: Update Sumit Semwal's email address
  MAINTAINERS: Update Sumit Semwal's email address and cleanup

 .mailmap    | 3 ++-
 MAINTAINERS | 8 +++-----
 2 files changed, 5 insertions(+), 6 deletions(-)

-- 
2.53.0

