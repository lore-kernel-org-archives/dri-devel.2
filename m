Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CBE1606A336
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 17:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZMCebglf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5D03B112D42;
	Thu, 10 Dec 2026 17:45:46 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A36D210ED75;
 Thu, 10 Dec 2026 17:45:39 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 18EE76246C;
 Thu, 10 Dec 2026 17:45:39 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 95FFB1F00A11;
 Thu, 10 Dec 2026 17:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796924738;
 bh=6S6UpXSbe6+pkJ8d6aDrk0pj1ouQETyo2NngYx1mAl0=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=ZMCebglfYCgbvaxEymLed43xN8Cn7tyzV0AA/YgNjbCARbdOzbQ1NOO4xo7ZQJv19
 FzfOqSaBS/67dSYNUIvRF2EKY2+/ZPQlwIzfjgg+tp6UxvvWbOK5p+8sX44bMnNYrv
 eie1HWt6bk45YAhvkrrxTNXqwCPkPyeyjpFIq/94OkPWDZdVVkOETiL+WfssD3RHWd
 lTgiEqYJ+naXSM9AmvQWJc0+nUUB0prJAvwSoeqKVmKZpZD+mJac4/tXCGNrcqZBNq
 G/zMzTqDUAVwlNBOp3Ehl7NC+MbV5erx6MNIKyRhG+loqfpWQT6pwZqdbbApqaRm+G
 1qK05+PviXS8w==
From: Konrad Dybcio <konradybcio@kernel.org>
Date: Thu, 10 Dec 2026 18:45:07 +0100
Subject: [PATCH v2 03/16] drm/msm/adreno: Use chip IDs for model helpers
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-topic-a6xx_ifpc-v2-3-84b7f1c14eef@oss.qualcomm.com>
References: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
In-Reply-To: <20261210-topic-a6xx_ifpc-v2-0-84b7f1c14eef@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Danila Tikhonov <danila@mainlining.org>, Jonathan Marek <jonathan@marek.ca>, 
 Bjorn Andersson <andersson@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796924717; l=10868;
 i=konrad.dybcio@oss.qualcomm.com; s=20230215; h=from:subject:message-id;
 bh=xn4m8tDW1m1l+GP2TrkrgXx/5JTR6J4bugx2kTU0xLk=;
 b=G0Tr5la1n/Z//rTKS3Pe0dxnUBG0Q2mSGoTpQBGaxgt4vS+5Hxr+aXJy5qMXqgeMBAfVJ/PS5
 TTWH4RPlgECAyeQGsR1cI4BntJVr555+zsTR4bYXZdrJEvZ1Awpg7vy
X-Developer-Key: i=konrad.dybcio@oss.qualcomm.com; a=ed25519;
 pk=iclgkYvtl2w05SSXO5EjjSYlhFKsJ+5OSZBjOkQuEms=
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

`revn` is an artifact of the past, kept around only to expose to old
userspace and not all SKUs set them. Use chipid for adreno_is_aXYZ()
consistently.

This happens to fix a bug where adreno_is_a618() would return false
for SM7150, as that SoC-specific catalog variant didn't include revn.

adreno_is_a615_family() is also fixed to include.. A615!

Fixes: a7165277ff68 ("drm/msm/adreno: Add support for SM7150 SoC machine")
Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
---
 drivers/gpu/drm/msm/adreno/adreno_gpu.h | 115 ++++++++++++++++++--------------
 1 file changed, 64 insertions(+), 51 deletions(-)

diff --git a/drivers/gpu/drm/msm/adreno/adreno_gpu.h b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
index 5598eb336be2..d98f9e572687 100644
--- a/drivers/gpu/drm/msm/adreno/adreno_gpu.h
+++ b/drivers/gpu/drm/msm/adreno/adreno_gpu.h
@@ -292,11 +292,12 @@ static inline uint8_t adreno_patchid(const struct adreno_gpu *gpu)
 	return gpu->chip_id & 0xff;
 }
 
-static inline bool adreno_is_revn(const struct adreno_gpu *gpu, uint32_t revn)
+static inline bool adreno_is_chip_id(const struct adreno_gpu *gpu,
+				     uint32_t chip_id)
 {
 	if (WARN_ON_ONCE(!gpu->info))
 		return false;
-	return gpu->info->revn == revn;
+	return gpu->chip_id == chip_id;
 }
 
 static inline bool adreno_has_gmu_wrapper(const struct adreno_gpu *gpu)
@@ -320,39 +321,43 @@ static inline bool adreno_is_a20x(const struct adreno_gpu *gpu)
 
 static inline bool adreno_is_a225(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 225);
+	return adreno_is_chip_id(gpu, 0x02020506);
 }
 
 static inline bool adreno_is_a305(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 305);
+	return adreno_is_chip_id(gpu, 0x03000520);
 }
 
 static inline bool adreno_is_a305b(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x03000512;
+	return adreno_is_chip_id(gpu, 0x03000512);
 }
 
 static inline bool adreno_is_a306(const struct adreno_gpu *gpu)
 {
 	/* yes, 307, because a305c is 306 */
-	return adreno_is_revn(gpu, 307);
+	return adreno_is_chip_id(gpu, 0x03000600);
 }
 
 static inline bool adreno_is_a306a(const struct adreno_gpu *gpu)
 {
 	/* a306a (marketing name is a308) */
-	return adreno_is_revn(gpu, 308);
+	return adreno_is_chip_id(gpu, 0x03000620);
 }
 
 static inline bool adreno_is_a320(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 320);
+	return adreno_is_chip_id(gpu, 0x03020000) ||
+	       adreno_is_chip_id(gpu, 0x03020001) ||
+	       adreno_is_chip_id(gpu, 0x03020002);
 }
 
 static inline bool adreno_is_a330(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 330);
+	return adreno_is_chip_id(gpu, 0x03030000) ||
+	       adreno_is_chip_id(gpu, 0x03030001) ||
+	       adreno_is_chip_id(gpu, 0x03030002);
 }
 
 static inline bool adreno_is_a330v2(const struct adreno_gpu *gpu)
@@ -362,67 +367,73 @@ static inline bool adreno_is_a330v2(const struct adreno_gpu *gpu)
 
 static inline int adreno_is_a405(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 405);
+	return adreno_is_chip_id(gpu, 0x04000500);
 }
 
 static inline int adreno_is_a420(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 420);
+	return adreno_is_chip_id(gpu, 0x04020000);
 }
 
 static inline int adreno_is_a430(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 430);
+	return adreno_is_chip_id(gpu, 0x04030002);
 }
 
 static inline int adreno_is_a505(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 505);
+	return adreno_is_chip_id(gpu, 0x05000500);
 }
 
 static inline int adreno_is_a506(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 506);
+	return adreno_is_chip_id(gpu, 0x05000600);
 }
 
 static inline int adreno_is_a508(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 508);
+	return adreno_is_chip_id(gpu, 0x05000800);
 }
 
 static inline int adreno_is_a509(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 509);
+	return adreno_is_chip_id(gpu, 0x05000900);
 }
 
 static inline int adreno_is_a510(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 510);
+	return adreno_is_chip_id(gpu, 0x05010000);
 }
 
 static inline int adreno_is_a512(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 512);
+	return adreno_is_chip_id(gpu, 0x05010200);
 }
 
 static inline int adreno_is_a530(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 530);
+	return adreno_is_chip_id(gpu, 0x05030002) ||
+	       adreno_is_chip_id(gpu, 0x05030004);
 }
 
 static inline int adreno_is_a540(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 540);
+	return adreno_is_chip_id(gpu, 0x05040001);
 }
 
 static inline int adreno_is_a610(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 610);
+	return adreno_is_chip_id(gpu, 0x06010000);
 }
 
 static inline int adreno_is_a612(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06010200;
+	return adreno_is_chip_id(gpu, 0x06010200);
+}
+
+static inline int adreno_is_a615(const struct adreno_gpu *gpu)
+{
+	return adreno_is_chip_id(gpu, 0x06010500);
 }
 
 static inline bool adreno_has_rgmu(const struct adreno_gpu *gpu)
@@ -432,12 +443,13 @@ static inline bool adreno_has_rgmu(const struct adreno_gpu *gpu)
 
 static inline int adreno_is_a618(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 618);
+	return adreno_is_chip_id(gpu, 0x06010800);
 }
 
 static inline int adreno_is_a619(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 619);
+	return adreno_is_chip_id(gpu, 0x06010900) ||
+	       adreno_is_chip_id(gpu, 0x06010901);
 }
 
 static inline int adreno_is_a619_holi(const struct adreno_gpu *gpu)
@@ -447,57 +459,58 @@ static inline int adreno_is_a619_holi(const struct adreno_gpu *gpu)
 
 static inline int adreno_is_a621(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06020100;
+	return adreno_is_chip_id(gpu, 0x06020100);
 }
 
 static inline int adreno_is_a623(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06020300;
+	return adreno_is_chip_id(gpu, 0x06020300);
 }
 
 static inline int adreno_is_a630(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 630);
+	return adreno_is_chip_id(gpu, 0x06030001) ||
+	       adreno_is_chip_id(gpu, 0x06030002);
 }
 
 static inline int adreno_is_a640(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 640);
+	return adreno_is_chip_id(gpu, 0x06040001);
 }
 
 static inline int adreno_is_a650(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 650);
+	return adreno_is_chip_id(gpu, 0x06050002);
 }
 
 static inline int adreno_is_7c3(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06030500;
+	return adreno_is_chip_id(gpu, 0x06030500);
 }
 
 static inline int adreno_is_a660(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 660);
+	return adreno_is_chip_id(gpu, 0x06060001);
 }
 
 static inline int adreno_is_a680(const struct adreno_gpu *gpu)
 {
-	return adreno_is_revn(gpu, 680);
+	return adreno_is_chip_id(gpu, 0x06080001);
 }
 
 static inline int adreno_is_a663(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06060300;
+	return adreno_is_chip_id(gpu, 0x06060300);
 }
 
 static inline int adreno_is_a690(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x06090000;
+	return adreno_is_chip_id(gpu, 0x06090000);
 }
 
 static inline int adreno_is_a702(const struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x07000200;
+	return adreno_is_chip_id(gpu, 0x07000200);
 }
 
 static inline int adreno_is_a610_family(const struct adreno_gpu *gpu)
@@ -509,10 +522,10 @@ static inline int adreno_is_a610_family(const struct adreno_gpu *gpu)
 	       adreno_is_a702(gpu);
 }
 
-/* TODO: 615/616 */
 static inline int adreno_is_a615_family(const struct adreno_gpu *gpu)
 {
-	return adreno_is_a618(gpu) ||
+	return adreno_is_a615(gpu) ||
+	       adreno_is_a618(gpu) ||
 	       adreno_is_a619(gpu);
 }
 
@@ -548,32 +561,32 @@ static inline int adreno_is_a640_family(const struct adreno_gpu *gpu)
 
 static inline int adreno_is_a730(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x07030001;
+	return adreno_is_chip_id(gpu, 0x07030001);
 }
 
 static inline int adreno_is_a740(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x43050a01;
+	return adreno_is_chip_id(gpu, 0x43050a01);
 }
 
 static inline int adreno_is_a750(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x43051401;
+	return adreno_is_chip_id(gpu, 0x43051401);
 }
 
 static inline int adreno_is_a753(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x43051701;
+	return adreno_is_chip_id(gpu, 0x43051701);
 }
 
 static inline int adreno_is_x185(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x43050c01;
+	return adreno_is_chip_id(gpu, 0x43050c01);
 }
 
 static inline int adreno_is_a722(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x43020100;
+	return adreno_is_chip_id(gpu, 0x43020100);
 }
 
 static inline int adreno_is_a740_family(struct adreno_gpu *gpu)
@@ -608,40 +621,40 @@ static inline int adreno_is_a8xx(struct adreno_gpu *gpu)
 
 static inline int adreno_is_a810(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44010000;
+	return adreno_is_chip_id(gpu, 0x44010000);
 }
 
 static inline int adreno_is_x285_family(const struct adreno_gpu *gpu)
 {
 	if (WARN_ON_ONCE(!gpu->info))
 		return false;
-	return gpu->info->chip_ids[0] == 0x44060000 ||
-	       gpu->info->chip_ids[0] == 0x44070001;
+	return adreno_is_chip_id(gpu, 0x44060000) ||
+	       adreno_is_chip_id(gpu, 0x44070001);
 }
 
 static inline int adreno_is_a829(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44030a00;
+	return adreno_is_chip_id(gpu, 0x44030a00);
 }
 
 static inline int adreno_is_a830(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44050001;
+	return adreno_is_chip_id(gpu, 0x44050001);
 }
 
 static inline int adreno_is_a840(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44050a01;
+	return adreno_is_chip_id(gpu, 0x44050a01);
 }
 
 static inline int adreno_is_a845(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44041400;
+	return adreno_is_chip_id(gpu, 0x44041400);
 }
 
 static inline int adreno_is_a850(struct adreno_gpu *gpu)
 {
-	return gpu->info->chip_ids[0] == 0x44051401;
+	return adreno_is_chip_id(gpu, 0x44051401);
 }
 
 static inline int adreno_is_a850_family(struct adreno_gpu *gpu)

-- 
2.56.1

