Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B3A9606A31F
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 05:14:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ksyxl9pL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE8A910E0D6;
	Tue, 29 Dec 2026 05:14:17 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5507B10E0D6
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 05:14:11 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-3875618ad88so558779eec.3
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 21:14:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798521250; x=1799126050; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gN3DfWVT8adCYT/VcTjnqJ1VD4ZgxlH+ulO2kC9u/rw=;
 b=ksyxl9pLq8gPigWkSN9Zg2OWXR1L10S72tFpjLKf1TiSISdCJwvqSKBUiDKcYOeeYJ
 Jtr66P4Pij1wkjL8eMjRp9b35A29qYLOZYbDScyivuKns3r8SUO59J36eWBvGVEqktQE
 aeusLRYr5UxZS8M20z4jxFi/WrnIodpxwHfBo6OA4lBTmdhangv8d4If4+wwlpDT3cUo
 K8rj7kBPv5FKKty6g6jk6QNwXrdGcS/RKKi9XYjKWmPyoYjjw58wPil56tfNk2WC4ERi
 hQI8fqLNVJ0qWSTiazn2nDsaoJTh8OzOunk5+rIymU7Fk5+tO9b36BPQa0+trWaxrgY7
 yOPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798521250; x=1799126050;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=gN3DfWVT8adCYT/VcTjnqJ1VD4ZgxlH+ulO2kC9u/rw=;
 b=oAEBcND2pG+UH/HYw47Kk1RE36OZy7oBrBHQtGJMQKLTmdFNynZUd3HyXhno+Oahvr
 gEnCwSNKBtmACERt+LQTQrV9KHCerarprPuPjg4BdnCq/lkD3w/1gj44i7cSKbVsv0Jp
 uFxBdmI1vToET65VWG6DrbDU0n0A7pPUdOde6GXp7Q7CqFS0YGsSeJTXOuFK7f+V3UK1
 aHT3CZu/D8pFPsPpfZY7/Q1twLWCsqNeK0yT2fm4SshV5M4v6wqlm3x7Tc5fWdmoqHi+
 gUjCxwPVHj1A1xcfFSxwaHhfrd4ghX+d7heO/fmid9fEAvO+wGMk1WxRFYklt/UBKaGW
 PVMg==
X-Gm-Message-State: AB4q+uG+/Ugesnv9+irFXsS2jm3L1zWlf8xnNkuNQqmUOVZhc7/o1miR
 3B/MPb9VYVfkcUzZqK81TEdYYjps0sbir4SAx8qrCvpXGe7UrWg2Gd9X
X-Gm-Gg: AZFdTZcx4s7DwJNUXYA33jL/OT1GVAbb1Tfkbkz1gtA3B3rRCxISviofVy7JRIdjsBg
 wu3UwaSpeXJhm3Xf3lScQDCknAQ1AWXOCac96icqxetn3iD/yG0BVkTl8QCCR1lGH/IRt7Nf8II
 VR2FnjgVgdHiVv3HMwxMLw0gr0P37H5PZtnjn8fwo+DuErIg5a+4dPMEsL6bfnlKYAOzSmVAw73
 XEXt8EI0qP6w29HNyDzzO90XWqk3Gor5vNjPmWQy+D0dAxqeC7570LrHoJ70JdB432uCU/5YlDC
 Zmz1NxA3CcRqfHgQuCULR/Ifmjdp5s86q5U7pcNXWtLsMrZUzLsJQTf1wKtsUj/evTQDwFURG7B
 AHT0yPD2uK5ABLwuuqEhqFbWBBZz1zMLDRnQg3nng0xeaulfSY8sxGgBgqAn6hF4cdjHRWdlEco
 uJJT0ooGp7AgGDcGdz6D7EwbL0mMGWp6jVR5MZb9/sOWr4T01XwxxLD//wSU/LRRNHbjD+2fDDs
 0m4D2+nP9gzIB3E+YVXIEd/YlgurckdmbMRrBNelyUFPeKJU6cSNgc5hdFiRet8K1kAh3qQf935
 T3vS91SzAhZgc6TlYn7dJ7x0w/XP/EJN50NkiPj2H/1SNRXyqmblH/AAYjuKZA1v3xzkiGbuO/k
 Y6UGMs1nwic/Pbsop/KJQjI7SgCCusCurxygut/5ETLzxztWDklsTKqug
X-Received: by 2002:a05:693c:87c2:10b0:38d:33a3:754b with SMTP id
 5a478bee46e88-38d33a383edmr16673692eec.2.1798521250445; 
 Mon, 28 Dec 2026 21:14:10 -0800 (PST)
Received: from localhost.localdomain ([114.205.61.184])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38d11f40658sm59257793eec.28.2026.12.28.21.14.08
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 21:14:09 -0800 (PST)
From: Sanghyun Park <z2ad0nam@gmail.com>
To: =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>,
 Sumit Semwal <sumits@kernel.org>, Philipp Stanner <phasta@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org
Subject: Re: [PATCH v6] dma-buf/sync_file: don't truncate the size of the
 fence info array
Date: Tue, 29 Dec 2026 14:13:54 +0900
Message-ID: <20261229051355.2083-1-z2ad0nam@gmail.com>
X-Mailer: git-send-email 2.52.0.windows.1
In-Reply-To: <20261210221918.58930-1-z2ad0nam@gmail.com>
References: <20261210221918.58930-1-z2ad0nam@gmail.com>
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

Hi Christian,

Could you take another look at v6 when you have time? The only code
change from v5 is that I dropped the comment you pointed out.

It applies to drm-misc-fixes as is. It no longer applies to
drm-misc-next after bc1673beace7 ("dma-buf: improve robustness of
dma_fence_unwrap_for_each v2"), so I can send a rebased version if you
would rather take it there.

Thanks,
Sanghyun
