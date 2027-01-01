Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F029D606A683
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SJ/fVgAO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C56D10ECD7;
	Sat,  2 Jan 2027 10:52:32 +0000 (UTC)
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com
 [209.85.128.46])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA94810E478
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 18:58:18 +0000 (UTC)
Received: by mail-wm1-f46.google.com with SMTP id
 5b1f17b1804b1-4ba013938d7so75363795e9.2
 for <dri-devel@lists.freedesktop.org>; Fri, 01 Jan 2027 10:58:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798829897; x=1799434697; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
 b=SJ/fVgAOSMX5Md2Iu69VubSak/UxFiHIP22OBcvDMSQqLMVOB9V0GHs8huepqGRNME
 nT3YTUAfJY360pDdrHZSkQhamwbsDWmJUgN/GP6zXpfJfwaTWYF+EEHSWmKKvXviIjb1
 MXr/S9AeQoNCa+wi9hlrrfUkejQrrYmTlV6tjsWOjL2kktR2s2/H+nYqncWeUv7/oXRl
 Jm6iAPpzAQCu4fUd8U1wXe2GHXCLcb37ptjxN6waV5/wyK47/JEyPySYuoRqjq6DTsMk
 +A9cXxv7Eza7CAldFjErSVNNRuh4kV1Oc7gVMSPNZ4p3YsLnFANns3V2EnjBfg8BO+/s
 Pv/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798829897; x=1799434697;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=qLNXR2NKnZ5SuESL6UfhyWN/0it8mjJgwM4YyCD9DRw=;
 b=OMsQIwllLIQKqWv/2IupJiHIXqtV1JaTGXT3bwlyWu/G6h/1ligsF4m5On9xs1uLNu
 WETxZLGGRtPJvfhjy8Srv0GbuJ09SAtuaLM28whaKPYYLdZ8PA+MUuV0N0q4uOQGGEDt
 lI2mkSkgwE4mCNTvGw1J7g2a9Cy8t6kfvJuj+mzX2PWIOzHjovw8qoT5GVurNzgJ6+qy
 inGncu1XNVJGDsFdtG68rt1E/JJjEe/ZQFx+zOQOn4Q8UL/aXzkJvT/8tHO+Rv7GZr1r
 ssR1wOMOV+1YUSBM6jBYNaYSGPCON1WVVhi+LIVLKyXdDvP3R1dJRreKtPa0xRkaycZr
 lqpQ==
X-Gm-Message-State: AB4q+uHIy6er58GvkU9VnLhJUCFgoPDTQevi2tSLRfqhUfxmcybI+TmJ
 PmPo19yuafUIP3ZBvlkHkigJ6sfeuQliSwbvxQHICr14wKAIp9v5l85j
X-Gm-Gg: AZFdTZc/WT397q7z9e/chL4572SjnuGXq80TL7eJu91RHja3A/zWpN/SGtSo79YTfq6
 9YVc2ui4twKt0t7rzgVI2ZCtqE9iSmN82vIKCjururznyNCsQjPNFp/+mJzN4PUGVFD0r/gIsIL
 /PLe09VLUnADWYSPCzrkE+8kOY7vNwiGiWG+jopM0YqDjmr8SDM8Ofi60OvTjZk45ZCAtthEeeV
 fITaoWgmWfU0JAci03eV75+hwbxkSpJaEUD6Tx8Mmw8xaDyjQw7RvUzwOoaSezoacf9NbvKUnTx
 w9zizY/cUKo1G69GOM3SB8djRZHro/vgZ2/axr1m6vpj1CpaUcqUc4tqY2O3ITnvCd+p6oHEp6P
 20c2tWelFshD0XEBAXaE2D4BbyVfceVUEdnz6vPSJ5YpmWQZ6wSySMEs8NepcnR6wH2ng09zOuQ
 h1AZ9RGKdwF+B9fDdgJK3mSnZ/pqFOtxCmTS4sgOKSF6YtiUh4TeV/0JzJ/eGtJXtf1pu7P2UqE
 BjOVkM3HgcsrYE9WnvqaOjcJH2FKMn2aH1pun5qUKnlJ4jE8WiUEzOTxRSRZzyRxZJquggeBMKO
 7D20GEHs0gvth8yAOvP197VoCtV/CRn+bjTSlsZe4+l316wyxTGE0YKvpW1ghkmO2KQvh5NFAoJ
 +LPCo0Z0R5e8BS8f3+2OJYFTOI4fAsaYqlN9oPNiR2Vy+FCKtBx1nc+K/1o1ygg7OdBN39NtumU
 +8m+aQRRYm+XeBB8YIfeAvZ6uZS84OqIuVqCFf6omj4/hLsuOcoJoIZxA3OpyFczXZhzOD5ERk/
 xk/sOC92cobH5d471v/1JhNOY8wYw==
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id
 5b1f17b1804b1-4bdcf8c0617mr471556995e9.35.1798829896979; 
 Fri, 01 Jan 2027 10:58:16 -0800 (PST)
Received: from localhost.localdomain
 (p200300f4af3bf000c813c5f2bfb2feb9.dip0.t-ipconnect.de.
 [2003:f4:af3b:f000:c813:c5f2:bfb2:feb9])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bf3baa405dsm384603325e9.14.2027.01.01.10.58.16
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Fri, 01 Jan 2027 10:58:16 -0800 (PST)
From: Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
To: Andy Shevchenko <andy@kernel.org>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 linux-staging@lists.linux.dev,
 Aditya Dhruva Bhaskara <adityadhruva2003@gmail.com>
Subject: [PATCH 3/3] staging: fbtft: small style and delay cleanups
Date: Fri,  1 Jan 2027 19:57:02 +0100
Message-ID: <20270101185705.34878-1-adityadhruva2003@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:58 +0000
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This series contains three small cleanups in drivers/staging/fbtft/
found with scripts/checkpatch.pl --strict:

- Fix continuation-line alignment in fb_tinylcd.c.
- Replace busy-wait udelay() calls with usleep_range() in process
  context in fb_ra8875.c and fb_upd161704.c.

Note: These patches passed checkpatch.pl --strict.

Aditya Dhruva Bhaskara (3):
  staging: fbtft: fb_tinylcd: fix alignment in init_display()
  staging: fbtft: fb_ra8875: use usleep_range() instead of udelay()
  staging: fbtft: fb_upd161704: use usleep_range() instead of udelay()

 drivers/staging/fbtft/fb_ra8875.c    |  4 ++--
 drivers/staging/fbtft/fb_tinylcd.c   |  2 +-
 drivers/staging/fbtft/fb_upd161704.c | 18 +++++++++---------
 3 files changed, 12 insertions(+), 12 deletions(-)

-- 
2.54.0 (Apple Git-157)

