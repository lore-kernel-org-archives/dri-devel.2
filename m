Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 158C4606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 11:04:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GeffZ9hs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BCB810E4AA;
	Sun, 20 Dec 2026 11:04:17 +0000 (UTC)
Received: from mail-qk1-f172.google.com (mail-qk1-f172.google.com
 [209.85.222.172])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F25F10F244
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 20:22:50 +0000 (UTC)
Received: by mail-qk1-f172.google.com with SMTP id
 af79cd13be357-94960131b30so225495785a.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 12:22:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797625369; x=1798230169; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=K/i0JcR/El2JbSX2z1Uds/SYbRXPi11/5SNHWuyXwnM=;
 b=GeffZ9hs2L2kCKXnldozESCAy733IzcxquU5tuJLu+nk6dRcDn9bgH1kRfXU3LuIQT
 0gp7K+3pc3qW/yiYO4bgSEj5HFCicgiQ7xaJnnf40vGkIQLSQoGpo6mUclfW8THA0Oi8
 ocasSKIM9kcDaq8VvzK5Y8OUQz6TOAS6Uvp3TMoWmSj3eBbLa7CMhf7UBnjG9YP3e3Pe
 tQU9sXp0K04nDYKfShFMgbSsV30b9dIML616asov2Qx6IMETO1fLkjbtlm7Y9UKKvvOD
 5DUVL+AyzS22x2xdZk42zV6Wja5uSD/DzM8nNQ6RobQFXLOK313npM2cGmv9UglCTXA9
 6lOg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797625369; x=1798230169;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=K/i0JcR/El2JbSX2z1Uds/SYbRXPi11/5SNHWuyXwnM=;
 b=QKM+WH6f+O9Vl5qqObbJO3vM072uRnbftYoYbQz5FpINK/4WnlnXSvqeUiAuulRFLG
 9SviOnANSgyKdFTnNPb+MLpLV4ypk5I3GENJiYt6o3XN/b/7bXz89qZFPkDZ+PJvNFdP
 w9zfMcTDCrK5Tx6sZ7gItKQ0VaTVaWoCqfy+3LvDq6efasmiuYf+4EfVYEnPfn1knlLn
 QxpSp0gXrutU+zBR5fSq6r19Uxo1zNqHC1DyK4WxweVA6bK6KgEilCUguDNgizPOudd8
 ja6thvWiLYvlYlIcALBk8dJNTBB1dNoPmSrzT7iVY7ZXU5X6rMohea0hmpjxA6G8CSXg
 U9ZQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFMRV60b6dYF8KUrwYXSTCwISgtK5htbh8bjGenXZzR7uPiPmYT9ovsfeuqTqwjNq2s2ZKuJUzh68Q=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHO3gCjiLxvfD/sAmb/tiQZt3e7g975Xilb0jV719+B0jx5mpq2
 H+wWubgXk8uZy59o/hrPmkws2nzOjglnPDLaIjXYVsFU5SQu6xbJTWXi
X-Gm-Gg: AZFdTZeTJSFJznHeUJ68AfREpHdhxnsF1rgvZ0v169fbEeVETuY3m3xw+go2/gGR/OQ
 f2NbvpuJUlSSEolGogSPA2qtEGxMbt+SyEVWSukikYfLGUSo8w9I6k74UHrrOmSqWgE0aGMA0Dg
 /Sr1nzdUDaHrjpCo4fmsM8CCM31Y/Ki9msIens7geCqmaVR9yING2YjS+AZVcCE0hZZ0AylLt/X
 bUXfwbu0eIhfcSPUBpu4UMvHJpPfr1xzUA95639pAltOFmn2bifoSjzSMfHb5JsZI41sjTg6UMH
 oqSZ31sLjowKQNZXwpXXTx+/8HKQxny8/gIm5TbZnZ6YB9HF02mMpoVKUOHOLXdYyYNWk/+jifK
 nkjqJj19Ce45dnWkoiAJKYDDWZTdISlFJj7O5drVGbG2OmdV8sFoji8B1ZrvcMRg2CJm866gYVh
 hnCaCP2v1L/WnJ4UcW3WjGS3qbw+W5Yd7xG1lU4+SCnF0aXCruXXJ2bQ8f4onF6xruPVAC+N/1W
 SGZ24gEt3mJdoFw4mQMXfXT3qI5v5ofRsEWl8IvSsAwovqa5plqpNkPH94SnNFKINwdtf+vryjE
 0EcGMV0sdR/A09JqpcODtITtlhSSRhsf5L0/2V/muU9xk3JRzQf5r+5RvC3kSoN5jm6yUhjPcQR
 28Vr2HeSfABeCjX66opmOWEekrj0WBo6CoieryqI9byvYhOZ9wEgd2vpcNkWpDyPR/BDSOQ==
X-Received: by 2002:a05:620a:aa16:b0:94c:9233:ed4e with SMTP id
 af79cd13be357-94f12c9c970mr963780785a.77.1797625368963; 
 Fri, 18 Dec 2026 12:22:48 -0800 (PST)
Received: from server01.dyck.services
 (hlfxns016cw-156-57-141-101.dhcp-dynamic.fibreop.ns.bellaliant.net.
 [156.57.141.101]) by smtp.gmail.com with ESMTPSA id
 af79cd13be357-94d3df63e14sm741566485a.13.2026.12.18.12.22.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 12:22:48 -0800 (PST)
From: Aaron Dyck <aaron.p.dyck@gmail.com>
To: alexander.deucher@amd.com, christian.koenig@amd.com,
 amd-gfx@lists.freedesktop.org
Cc: harry.wentland@amd.com, sunpeng.li@amd.com, siqueira@igalia.com,
 matthew.brost@intel.com, phasta@kernel.org, dakr@kernel.org,
 dri-devel@lists.freedesktop.org, Aaron Dyck <aaron.p.dyck@gmail.com>
Subject: [RFC PATCH v2 3/5] drm/amdgpu: do not fail a GPU recovery for an
 error before the ASIC reset
Date: Fri, 18 Dec 2026 16:22:30 -0400
Message-ID: <20261218202232.1584120-4-aaron.p.dyck@gmail.com>
X-Mailer: git-send-email 2.52.1
In-Reply-To: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
References: <20261218202232.1584120-1-aaron.p.dyck@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 20 Dec 2026 11:04:04 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

amdgpu_device_asic_reset() stores an error of
amdgpu_device_pre_asic_reset(), for example of an IP block that failed to
suspend, in asic_reset_res and then resets the ASIC anyway. On the
default reset path nothing clears the field when the reset and the
reinitialization succeed. amdgpu_device_sched_resume() then reports the
recovery as failed with the error of the suspend, although the device
works.

Today this is a wrong error message and a wrong return value. The next
patch rejects user work after a failed recovery, and would reject it on
a device that was reset successfully.

Keep logging the error, but do not store it. The result of the recovery
is then the result of the reset and the reinitialization. The reset
handlers and the XGMI reset work store their own result in the field
and are not affected.

Testing: on a Ryzen 5 7600X (Raphael iGPU) with the series as a backport
to RHEL 9 (5.14.0-741.29.1.el9_9), a test-only patch made
amdgpu_device_pre_asic_reset() report -EIO for one recovery started
through debugfs; the MODE2 reset itself succeeded. With the next patch
and without this one, the recovery returned -5 and every new encode was
rejected with -ENODEV until another recovery ran. Without either patch,
encodes kept working. With both, the recovery returned 0 and encodes
kept working.

Link: https://gitlab.freedesktop.org/drm/amd/-/issues/6292
Signed-off-by: Aaron Dyck <aaron.p.dyck@gmail.com>
---
 drivers/gpu/drm/amd/amdgpu/amdgpu_device.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
index ca9be154f..0a1579986 100644
--- a/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
+++ b/drivers/gpu/drm/amd/amdgpu/amdgpu_device.c
@@ -5717,12 +5717,14 @@ static int amdgpu_device_asic_reset(struct amdgpu_device *adev,
 retry:	/* Rest of adevs pre asic reset from XGMI hive. */
 	list_for_each_entry(tmp_adev, device_list, reset_list) {
 		r = amdgpu_device_pre_asic_reset(tmp_adev, reset_context);
-		/*TODO Should we stop ?*/
-		if (r) {
+		/*
+		 * The reset below runs also after an error here. The result of
+		 * the recovery is that of the reset and the reinitialization,
+		 * so the error is not stored in asic_reset_res.
+		 */
+		if (r)
 			dev_err(tmp_adev->dev, "GPU pre asic reset failed with err, %d for drm dev, %s ",
 				  r, adev_to_drm(tmp_adev)->unique);
-			tmp_adev->asic_reset_res = r;
-		}
 	}
 
 	/* Actual ASIC resets if needed.*/
-- 
2.52.1

