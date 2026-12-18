Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F708606A32D
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 08:34:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zBXT4mQH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8179112671;
	Fri, 18 Dec 2026 08:34:25 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1B05F10F066
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 01:35:25 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1a3c08d6928so2150564c88.0
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 17:35:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797557724; x=1798162524; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
 b=zBXT4mQHQIOT9pblvABevMN8NPXgJ9WMFVc1rgZz2NUdw/Uo9nNMRoTPIix7A4+KkL
 /6PprSY3YbuqcDDsmNJs90iuM1C4LRmR4GLUbEi80ARRpJJTj0wwDBgu/uKtfFfqjcXH
 lOzbCifJMD2wUfXzgTqUnPJZ3ZG9niHntX3BLh7lW6qFUP69hxpAMtSdh1pghuoNOqbW
 ClkbgRyKVG7otFsJmnVS6YgFitXVRRG5WkXDoY/RJEyjdrxvWN3JEhACb57Tik4mKW/T
 HJ8MiiT2HcoNRWA14rRU76j0K0RaMp2q4WWzcqyx77+equ+1pBC/CZNo89dwhltWLuEM
 fWIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797557724; x=1798162524;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=FKwNkzmdZnep8v7r+IO5GLASlzwolCp2vy/BflOQ+rk=;
 b=QnXRQVqDWAaXQwNeZ0iSVN6TVsSXvfPSrCzlbzLEd8FJjtaK0CpSpDuS1pKHctrCtz
 eWdNb8WttmTriENuSz5xtX110V0xzSZyW5Ej022PrHSX9PWSP7tHFIzQdReMOoX171sw
 54O4zktB/m9lhzo6XWijYnDwkjNX2COkW697eN+mst3mxwFV8LISZHrLMwTaglRAYGS0
 lqGsk8coS31s/KQZHGPKh//hjdvg+oDkIwLH1P4e/luugulxKvOg4PqJWvKVHxQ8crPW
 NCOZcpuElvsaNQbxJ+QygSOB6tzLnTNzq2YWIc1onxISlyhq4UkpN44zN0jKWHKKdIS3
 Y4lA==
X-Forwarded-Encrypted: i=1;
 AL+hErFqYecTyn1f43m6xe1vx3o+1W/hi5yJfr7zq0Y2GBj85xKo60/sLt9drDIO1LRyLlw/mU2NZbcsELE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFoq3T3SPgYk9905IXzNn5jDVakX7ZTYJIdayYw+Lnp3vM0O9+N
 z0+szacgvTrBSJdFsaAQxluZRQHHwdV8Fl2kYcORrnnSeuVnVnT8pxsRg06R5mU=
X-Gm-Gg: AZFdTZdyPem+flDFGadvKKi+WgjtgcEcmJgCKSujytbmvRWi/ZK45gvg5/56p/9yeyb
 BcrkSpkTzBEMb0o7O3bwhxYMPkdayMBw0vHti/rR/xJmmE+eGcGOmqP+UJBfUFkEMKJwkIaoI7H
 TXar2YDAVizZR/CAKU9XvxOW6TtAGPZ5Ao7AFZAb/lYGk+9AILAb5VfWk4FY4/l9+sr5KqukwhA
 9KLbLPMZqVmozbJ6D7iS8lx7F27fC3EH5lUue8/45mpgcPtZi/XEGC2h6a+6QdbawCZ0rYQ+y34
 u0x48k/J6mhvgj6HcR/1l9Jv2OHyN+RHt2g2kmvTXB3LEnf9bS6BMc9gXofN8i1SSlMN2A/wz+g
 4ldMFa1icNhaamgZlDhxS9D9vA1RvOrdpa4kO6DITswSLiggoYUEQ1e/nfDHt5LiTaY0F3lyGXb
 m/Y1JfGceiZqZTb/wIdWnCZByKl+IAtDZ05x+iZIVA6vKEl3qWeMgOLw2KupzhaXw2TKfftuyeU
 LRfy83cg5edVKftrqtgUg4o9i9KTsBXKpbsocmJRVIOODdQh8PLksJ7wn7BuvGbgvjYGy4rlVdj
 GBPWRnOp+2L3sr3wlIF+CCQsxl7rGGT+uUKVqK80Qlr6HM8T2UusnL/33Sn2lAoGMrbPypRI5S1
 MxH3Ov5EajkFpHOO0qzHu1LY=
X-Received: by 2002:a05:7301:fa87:b0:38a:7abd:3c75 with SMTP id
 5a478bee46e88-38a84dd6795mr702586eec.28.1797557724198; 
 Thu, 17 Dec 2026 17:35:24 -0800 (PST)
Received: from ninhodevil-omarchy ([2804:d45:b02c:7700:d987:2f67:3580:4cec])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a5a05ec8dsm16046225eec.21.2026.12.17.17.35.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 17:35:23 -0800 (PST)
From: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Andy Shevchenko <andy@kernel.org>
Cc: linux-staging@lists.linux.dev, linux-fbdev@vger.kernel.org,
 dri-devel@lists.freedesktop.org,
 Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
Subject: [PATCH] staging: fbtft: tinylcd: align arguments with open parenthesis
Date: Thu, 17 Dec 2026 22:34:49 -0300
Message-ID: <20261218013449.34095-1-danielgabrielteodoro17@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 18 Dec 2026 08:34:25 +0000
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

Align the continuation line of the write_reg() call with the
opening parenthesis to fix a checkpatch "Alignment should match
open parenthesis" check.

No functional change.

Signed-off-by: Daniel Gabriel Teodoro <danielgabrielteodoro17@gmail.com>
---
 drivers/staging/fbtft/fb_tinylcd.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/staging/fbtft/fb_tinylcd.c b/drivers/staging/fbtft/fb_tinylcd.c
index afa8f1c74..d58b12472 100644
--- a/drivers/staging/fbtft/fb_tinylcd.c
+++ b/drivers/staging/fbtft/fb_tinylcd.c
@@ -38,7 +38,7 @@ static int init_display(struct fbtft_par *par)
 	write_reg(par, 0xE5, 0x00);
 	write_reg(par, 0xF0, 0x36, 0xA5, 0x53);
 	write_reg(par, 0xE0, 0x00, 0x35, 0x33, 0x00, 0x00, 0x00,
-		       0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
+		  0x00, 0x35, 0x33, 0x00, 0x00, 0x00);
 	write_reg(par, MIPI_DCS_SET_PIXEL_FORMAT, 0x55);
 	write_reg(par, MIPI_DCS_EXIT_SLEEP_MODE);
 	fsleep(250);
-- 
2.56.1

