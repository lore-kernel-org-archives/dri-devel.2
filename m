Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01380606A686
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 01:32:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K00o4xa2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 620F310F280;
	Tue, 29 Dec 2026 01:32:08 +0000 (UTC)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E065810E2E5
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 01:32:01 +0000 (UTC)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8f2a3f8942aso1055717b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:32:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798507921; x=1799112721; darn=lists.freedesktop.org;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
 b=K00o4xa2XggW8Q+vssWZy4o5YwVrTwv4aLTCzlghIYgJOPJhiCJtFctHGkKVCwu2Su
 DpGEx3+bXTiMHKFu6WdI2RUjvxUKvzoYTI6q99Eezjl2xUx1ouQcsDIAUPGxr2ADtJuf
 wraJKp69/YzOefC83PZwNXSBJzqU63WrrwMI1t8Dy/zWZ0PL01X3ky/JLQVOKpcykwo2
 Es1PFJRIc2CqMkQ9Rzy7gt58VJHFf35s42Q5WykWvQkMOi93qLpT/JhX1wlf+2RFOgEo
 flMHQV2s+NSqxDKCZAPdsccq72e713GbcXAMUo8Hdvy4ANm+t2HMtl2VABC/XCJw7z9K
 cgOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798507921; x=1799112721;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=YMrw2qQ2Vy7KM7d7/OtD478xTlZ04LhFeKuIO+B+qHM=;
 b=xOv6QrjV7hdUfCOnfPgW65c8CrlzxgiNtyoMRDdPKEZED1napwEJ87H3N119dg+PhV
 kEwjN2dIWVTB0qehZtL9BTL5bBX3Yg8R+mwAuYECo5Xc8w9IuBIDoP517ZquzEE6hat7
 LQkv1ttN7zrWtxUM5vBwy44+XA8k/SEODRXRdfZ6WBV6HNqc6slXT78ne5z3pZMD3wQb
 FoGcRvrHJDb6cv5TBzW8GZKtPuOYQtbl1QElEdwPehv2QNJwxj3/3ejZy+Vo0aCgOy39
 4T9CSjS6gVs3KWNi80/md0UTkpYzxRwHAdfNW4AzN4lWblVSacElS5YkQ/AD3/gyub/B
 ZNBA==
X-Forwarded-Encrypted: i=1;
 AL+hErGMfs+0vTvxleRTEy5t361tUZ4hvG0d5KZDf7WqKaL/10y8XLrolnpFLl1SSoy+8HYtIqMQnSAS0QU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uF+qjrX2EuIqnBE2uDcF/wAfmzoHSB+0T1H63JlJS8DXyhQmxRB
 jnNvcO6h9r9hMn6Fg4qoxV4KUmdBcvSs9baJPzOPtz4lqn/+eAC5SWN4
X-Gm-Gg: AZFdTZfuI8tCSjbxrmNmsMDir31WNDqHBwAE2/9yqWzjnTNwUp/vt75lUJDpqp82/I8
 utO9oIlzdWW+CoR/MM6bAnGskwu5IDDr3BSnpfBcmZDl9kNLHYa6uBD/PZpdIUgZgvjboWXOKfD
 iPofA/Wuxnf5WtIt6SirGBgxDUhqPG1SvBj6BHMUqxlOpfotL1muJqYSXt75rH98wc4ncsC/8Qk
 ANgyyBwCn2mcaLq5OBR6ZWlDZcKNCtI800IzA3/sppL4tKqO3liz+Dv+I+rHtzwVDk+pkZI6e6o
 wVExCPCIwvvQuuSL27RHgenJjfw3aMNqrKKQ2oH3gbOiQtgr9gen1jX4Iah1k6cAM13Gt3pN8z7
 TU4KMwxmzdS/pqOR8mOTLK98hEDQ3ZHgNEQA1W+TGj1Hf5xeSZC9zh8PO4YwuyFlG3yC/vGwAnO
 nb4u/poGTaLURSDrwNlHFQn/zMcwN+dLzrwJX4dbEtH50pOG1qxZUvubq2lanRlwULDKgzd0LJZ
 rG9SgrkflMmBvKrfWk3sgPuVJdtQDUJph6tpU7oCp61VCU3iOL3yjYkpoIuIdgDatwBHxUEM18L
 eVhssU0d8M0p8VBGKmqW4Cs0yusQ/zTyXzv9FWzT0OFopN/K23T58N2/ptOgCRqxGGqwhkNU/q4
 frWh7Nz0UhehEzfDaT4ajLHvLZuS85RNkdSC3MZRw
X-Received: by 2002:a05:6a00:b52:b0:8f2:3cd9:c2fe with SMTP id
 d2e1a72fcca58-8f274c0a284mr17299596b3a.4.1798507921222; 
 Mon, 28 Dec 2026 17:32:01 -0800 (PST)
Received: from localhost (32.16.125.34.bc.googleusercontent.com.
 [34.125.16.32]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8f2462a0efesm21000174b3a.56.2026.12.28.17.32.00
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 17:32:00 -0800 (PST)
From: Chia-I Wu <olvaffe@gmail.com>
Subject: [PATCH v2 0/5] remoteproc: use identity mapping for Q6V5 on x1
 googlebooks
Date: Mon, 28 Dec 2026 17:31:38 -0800
Message-Id: <20261228-mica-adsp-v2-0-4605bb83dce9@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHoNM2sC/02NQQ6CMBAAv0L2bE1bCC2e/IfhUMoCayyQFomG9
 O9S9OBxksnMBgE9YYBLtoHHlQJN4w7ylIEdzNgjo3ZnkFyWQvKCObKGmTbMLNeFLkotS5Vz2P3
 ZY0evo3WrvxyezR3tkgLJGCgsk38fs1Uk79eV/91VMM5UpVE3qlN5xa+9M/Q428lBHWP8AHgRS
 cu0AAAA
X-Change-ID: 20261204-mica-adsp-384846826730
To: Sumit Garg <sumit.garg@oss.qualcomm.com>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, "Joerg Roedel (AMD)" <joro@8bytes.org>, 
 Srinivas Kandagatla <srini@kernel.org>, 
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>, Arnd Bergmann <arnd@arndb.de>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 linux-arm-kernel@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linux-remoteproc@vger.kernel.org, Chia-I Wu <olvaffe@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2471; i=olvaffe@gmail.com;
 h=from:subject:message-id; bh=9fLgdlUFRqh3NlUG7Lhg4Q3IB7uuTqJpOPwAgWJFGO4=;
 b=owGbwMvMwCV2uuv6dHcvAWnG02pJDNnGvL1q/noJLeGyDJkVIkxphzrWXj/753mR5vK+2Vyam
 YEGS2d1lLIwiHExyIopsuxU+vw1MKPw8h3hxnUwc1iZQIYwcHEKwETCfzEy/Cu3mbWZq+XIibyF
 DtpbHuu67vgc5MfcZKx03axgEUPubYb/bnEz9k7kFr5wbtvcTKOcB/elPv7w33f1wC2Vw0r/qi8
 /4QUA
X-Developer-Key: i=olvaffe@gmail.com; a=openpgp;
 fpr=8C8F791802BBB330399230F27CB6CD58BE1B6831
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

X1 Googlebooks boot the kernel in EL2 but the FW lacks
QCOM_SCM_PIL_PAS_GET_RSCTABLE support. We have no choice but to use
identity mapping for Q6V5.

This is the main quirk required for X1 Googlebooks to work with upstream
kernel. A working branch for Dell XPS Googlebook can be found at
https://gitlab.freedesktop.org/olv/kernel/-/commits/mica.

---
Changes in v2:
- make qcom_pas_ops.get_rsc_table optional and check for it in
  qcom_pas_probe
- add a fix for commit 5bdab8e3f7651 ("misc: fastrpc: map ADSP remote
  heap into remoteproc IOMMU domain")
- Link to v1: https://patch.msgid.link/20261224-mica-adsp-v1-0-798e8b7f7390@gmail.com

To: Sumit Garg <sumit.garg@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
To: Konrad Dybcio <konradybcio@kernel.org>
To: Abel Vesa <abelvesa@kernel.org>
To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Will Deacon <will@kernel.org>
To: Robin Murphy <robin.murphy@arm.com>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>
To: Srinivas Kandagatla <srini@kernel.org>
To: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
To: Arnd Bergmann <arnd@arndb.de>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: linux-arm-msm@vger.kernel.org
Cc: iommu@lists.linux.dev
Cc: linux-arm-kernel@lists.infradead.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-remoteproc@vger.kernel.org

---
Chia-I Wu (5):
      firmware: qcom: make PAS get_rsc_table optional
      iommu/arm-smmu-qcom: use identity mapping for X1E Q6V5 in EL2
      misc: fastrpc: skip remote heap with iommu passthrough
      remoteproc: qcom_q6v5_pas: fail early without get_rsc_table
      remoteproc: qcom_q6v5_pas: get_rsc_table is optional with iommu passthrough

 drivers/firmware/qcom/qcom_pas.c           | 15 +++++++++++++++
 drivers/firmware/qcom/qcom_pas.h           |  3 ++-
 drivers/firmware/qcom/qcom_scm.c           | 17 ++++++++++++++++-
 drivers/iommu/arm/arm-smmu/arm-smmu-qcom.c | 16 +++++++++++++---
 drivers/misc/fastrpc.c                     | 10 ++++++++++
 drivers/remoteproc/qcom_q6v5_pas.c         | 23 +++++++++++++++++++++--
 include/linux/firmware/qcom/qcom_pas.h     |  1 +
 include/linux/firmware/qcom/qcom_scm.h     |  1 +
 8 files changed, 79 insertions(+), 7 deletions(-)
---
base-commit: ec4bfec84a86f7dc056c3d44d7bf27e394e2c2d7
change-id: 20261204-mica-adsp-384846826730

Best regards,
--  
Chia-I Wu <olvaffe@gmail.com>

