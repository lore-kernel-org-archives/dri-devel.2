Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80721606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:44:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=e2odL0M4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6E2AE10FBDB;
	Tue,  8 Dec 2026 15:43:48 +0000 (UTC)
Received: from mail-pg1-f180.google.com (mail-pg1-f180.google.com
 [209.85.215.180])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0055B10E02E
 for <dri-devel@lists.freedesktop.org>; Sun,  6 Dec 2026 02:48:49 +0000 (UTC)
Received: by mail-pg1-f180.google.com with SMTP id
 41be03b00d2f7-ce1339cfa3dso267139a12.3
 for <dri-devel@lists.freedesktop.org>; Sat, 05 Dec 2026 18:48:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796525329; x=1797130129; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
 b=e2odL0M4vOz459MDIDkOpRgDAT9zvq1c7pc+VpIv/RzISmEEI0kknuoZt+VX6HWyqw
 FWIGdD2VjRx0wlmymXVQRNOAJN1OA2G/5L6RLJqLKtMRlJXi5su6xaG0ql1y/rAZJ4lY
 /mp2qhRVQWIwfVWxRuTyorFftWPn1bgsnNcUS4RpDMBkrBllW26JEARvPSoYRV3d/v39
 cuC+MfL8ox/tlO0tp33K5kltvX0cvNSmh+T+OgmwycS+/5BhnNINvIkBIYjiKfYl/+HD
 1xB16Ol5AId44jfJyAXYLAe07khRe+S3vwuFXoxRp5onUuoe1KX+5DsxAo77rRjUIO4e
 RmHA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796525329; x=1797130129;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=80sfQGYEuA6OWvae2SJWhWA1R4UdRWta8Nu10YcL8N0=;
 b=z5CNID9XftkW0fzGWf43dMMHTuFSS8kpM5pveVLTSWOSfbtwtG1c6Fyo/g6krmqBKS
 NWROqKyyvYhjXfbwQIboQ6v8ds1yTdj9+Ro0viHSJeHT5VF+60S5W/byuTdGlizDcuiK
 YHCr8Lmw8HuNlrPqzVpcCjNwuC+MkSpag1goO/reBR5dNsVNh2k0vk3XKkLKOrBJA0Ro
 6gPC2PS5uxyiG/UEzBvec04MTGRB1cD1GCtNBxY3zV6mxHzqSCMB/4MsXIKXaTpZV+W0
 1USzePhAWxIoEh0peMQOWJfWfEdnoObuxZ3R0ch0pqlLtwYJSbqhOgMWVWCZuCvu8GzB
 RADg==
X-Forwarded-Encrypted: i=1;
 AL+hErHuXd2B/MOBM2YgJ4AbPpkS13QENk48mgJzKUtC/+3hL9M6bmutPsBVTsTs18n8kmbQVOXuJgiQWRs=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/a2A9CCfaziaFKyBqxzO6NWhS4pk+7ShWPuTgf0aLZpWOqpUqQ
 HCCZmlfonrB1n6VxbZruY36bETzWQJGZRkGApuJ0al0vwRgPz0Jsb1ug
X-Gm-Gg: AZFdTZfl5vm0FVQe/P8av7wX+OOom4IFmi1hhbcRAnctR+glf0gPycepQh781Lmb1PA
 04B2XWM+VSja4FcYU9BHvrnnW+k+Nt1ww3zejAedsc92ZP7+oA6JlY3SuNVOcTGeH0QYIQTg+jh
 sTsHxVHju2zQ/32l5402lSAJraiFcRyjd1eNb4Pz9CINLQwQlNytsETBTYvqxS2+tyLAGBorQsh
 TBfwzuQ4FR1F0dMWhGNC0zd9M6SkYTO5GR61KOecvzzAPBMPvqlR/i6rvH8vV4H5e9wqgbQ7HDh
 pl9bNDzGc1/smVNg8bdC7hxMuZxJckBrZFiqAxdt9MVkcpmjg70E7TupQs3DaF3XmJPzUdsynti
 jgNHxYKh0ELAueW6STHwsjPB0ejvOh1STNRv+zR9NkfxLaYIP5iPCKW9R41B0MVHhS3nM8kxuVD
 nREN5SUGqogPb40PK1MFSzg8v75Z5/rgLuA1/ScCDlgqfyb2Ow4NBhesHEPuqevXdOyC3DZQsT7
 5YbWQBKFvszmB0J93eKZBxPUyaHQhSSq91CXf5nAots+4gzBCk9TBNnq8cXwD6732FXRL5giVK5
 6L6+SHEvVUFXADoEriA5u96faZZ++MeMUUF8SHme8FZAzlZEyzpt3cKpfv1YP3x2ekZh7oIlvER
 R5g==
X-Received: by 2002:a05:6a20:431b:b0:3eb:4b16:1afb with SMTP id
 adf61e73a8af0-4156241af35mr6976789637.56.1796525329430; 
 Sat, 05 Dec 2026 18:48:49 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad4:154b::21f:db])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce14ac081c7sm37523a12.29.2026.12.05.18.48.43
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sat, 05 Dec 2026 18:48:47 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>, rafael@kernel.org,
 Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>, Johan Hovold <johan@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
 Takashi Iwai <tiwai@suse.com>, dri-devel@lists.freedesktop.org,
 driver-core@lists.linux.dev, linux-sound@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, Zhiqi Zhang <zhiqizhangg@gmail.com>,
 stable@vger.kernel.org
Subject: [PATCH v3 1/2] component: release match data on add failure
Date: Sun,  6 Dec 2026 10:48:32 +0800
Message-ID: <20261206024833.37825-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206024833.37825-1-zhiqizhangg@gmail.com>
References: <20261206024833.37825-1-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:15 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

component_match_add_release() transfers ownership of compare_data to the
component core so the release callback can drop it when the match list is
destroyed.

If __component_match_add() fails to allocate the match list or grow its
match array, no entry is recorded and the release callback is never run.
Later add calls after matchptr already holds an ERR_PTR have the same
problem, because callers batch matches through void helpers and have no
return value to act on.

The stored ERR_PTR can also be passed to component_master_add_with_match(),
which dereferences match->num before returning an error.

Release the compare data on add failure and make
component_master_add_with_match() return the stored error when it receives
an ERR_PTR match list.

Fixes: ce657b1cddf1 ("component: add support for releasing match data")
Cc: stable@vger.kernel.org
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
 drivers/base/component.c | 17 ++++++++++++++++-
 1 file changed, 16 insertions(+), 1 deletion(-)

diff --git a/drivers/base/component.c b/drivers/base/component.c
index 655d68deb5..6b84ce9581 100644
--- a/drivers/base/component.c
+++ b/drivers/base/component.c
@@ -356,6 +356,14 @@ static void devm_component_match_release(struct device *parent, void *res)
 	kfree(match->compare);
 }
 
+static void component_match_release(struct device *parent,
+				    void (*release)(struct device *, void *),
+				    void *compare_data)
+{
+	if (release)
+		release(parent, compare_data);
+}
+
 static int component_match_realloc(struct component_match *match, size_t num)
 {
 	struct component_match_array *new;
@@ -387,13 +395,16 @@ static void __component_match_add(struct device *parent,
 {
 	struct component_match *match = *matchptr;
 
-	if (IS_ERR(match))
+	if (IS_ERR(match)) {
+		component_match_release(parent, release, compare_data);
 		return;
+	}
 
 	if (!match) {
 		match = devres_alloc(devm_component_match_release,
 				     sizeof(*match), GFP_KERNEL);
 		if (!match) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(-ENOMEM);
 			return;
 		}
@@ -409,6 +420,7 @@ static void __component_match_add(struct device *parent,
 
 		ret = component_match_realloc(match, new_size);
 		if (ret) {
+			component_match_release(parent, release, compare_data);
 			*matchptr = ERR_PTR(ret);
 			return;
 		}
@@ -516,6 +528,9 @@ int component_master_add_with_match(struct device *parent,
 	struct aggregate_device *adev;
 	int ret;
 
+	if (IS_ERR(match))
+		return PTR_ERR(match);
+
 	/* Reallocate the match array for its true size */
 	ret = component_match_realloc(match, match->num);
 	if (ret)
-- 
2.54.0 (Apple Git-157)

