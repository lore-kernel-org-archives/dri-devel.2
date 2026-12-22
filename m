Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AC6D606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 10:37:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vGgF1OT/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 655AE10E94E;
	Tue, 22 Dec 2026 10:37:19 +0000 (UTC)
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com
 [209.85.215.169])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 971E110E94E
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 10:37:13 +0000 (UTC)
Received: by mail-pg1-f169.google.com with SMTP id
 41be03b00d2f7-ce23d98e37cso221527a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 02:37:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797935833; x=1798540633; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=VwxGFAnngXZ8gp/mlx72aIXijlIdV+j7PRgdl72y92k=;
 b=vGgF1OT/fatoVfj5/dBm2cT+FhMXo1aKBDDUWsiU8ipA6URIRNzdbamrRofPoo6FRc
 GdFczVIQM1I7zLwlU9WHnEjaTo/Ma3JwSsVhtW95Oc6A5qoUAn35Tt9nohXwG1BHh1Me
 g7VQmLevNxsXRsnkqA9/hme5LCb8GKnD97Z92tx6lTpMDXmf7X+BkQcY/Cwt7FVWReOt
 zoS09o509DcKqgl4V0986tEAXbwUZKjxW9xQIh0D6/blQmlW7/0wjrCd6htVUcoA/0Iw
 6SCVyJ04H8AhdtzxnAnzA+K8HKwg99qVQRvG4gOZJPRFw8oOqo5rcOtJ/Z757vGu6EzM
 x7Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797935833; x=1798540633;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=VwxGFAnngXZ8gp/mlx72aIXijlIdV+j7PRgdl72y92k=;
 b=IFxgBYom80nkN2XxcagUuwr7tFrFWrP0D7lXgpUUAf2C7btvVnS6JlDsz5VaUeEPFg
 0EAHu9+YCJ7ctqWQXuPEmm6zZQQJKgxyrMgV8B6ABGbQdMVdfu4LbhMqg/sZwUN5kHHf
 cyvv0psrS0yoj/qY3qPYeRxmO19pRR7JYxowGWWdsG/++sMgVDCyBUZ2/UkHlUaXWW6N
 x21rxCWlG+NTdC8adACIfrOtXUyfkfwezTXywzmsbtkUhSCByPZEs0dsOcC2Qegd92pC
 rC/2knsO/766fGaiaYuEK5ofUQK1rOEmvL2C6cYVb7cHB6b7lhYkAN8OdWxvWEI9Xlgt
 KibA==
X-Forwarded-Encrypted: i=1;
 AL+hErHGXGFDhnIEjFiPV9SpJEwJQvvM/dOtoszUdf5LqJRsJNSfTbImh4eCqzJkENbdoHfBrgR6r0kjg98=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEAFcIzAxGH9ffW/bFNOG3Hqjp30ig9vPHL4t867hYVfqSYeT81
 a//dbhaDgC+mGTBDlXx3XUXD45k+3P8G3OBtxqPR/Sa3Ge/HyNlKlq/C
X-Gm-Gg: AZFdTZf+kfLZP0fOSVyNz/wWVlMw+R2/gUQpIoQbG0G9BFJC6sMqIbCXygh6N7wHzJw
 HnUdOQIXMinkNZFVaW6toZQcDp8+B2ryfqaZHjYpRVeVLslOX9oSUKAoSnGsSj0e9UDsHEZqlJn
 B+5vfdKVwXNUZb7Lc/CEdr++Ll5LyYBQZAQ7BxFA0Jj/592xMIErDhyTA+mgv9madhkXP7UKryH
 W2S4MU4gVA7RoWQ4d5nYj8NaGxohUMz0glmhvkv1t/xI5GCA50Pjw5ZxSAFczOU7q4fCzdTySis
 xQI6J5FJR+ZCFbtf4eKxTljXHKUcFSWTlmN7ioBLmlA69Z4WWQVQPQZaKJLBYHN6pTwOVtO9H7x
 O5Wv+D10XYJjEW60aDZoyVyxr/tbzNYlvsl+iLdjgs+1IliKO4GqMgBgYa3hSE1Jvh/iB8vUh8w
 t/hOz18JTpsS1E+QHBu51rWBIja1ge8BeZPH3VUaVSx5lXZViGW8LfCaPdf07fT/2YMc9/OUSt2
 hGGg1HCQIUR76HxCw5xDq1eNY2+pu5CHYAeWC+O3izlvveycMZQ5xTFUQ1cq1XPPWZnOmVq5Hd7
 K0mU/nr2zELYxYlCS9LVWJM5JSO2IB510KBy3ugts3EDcuP9sBJMElCt+NhE9P63nn9ukZ3Dw7t
 cBENiiBVy2kyk6iSdf8qzxQsqRvj3yI1XF7Cj3ePXqhRomy1yc6n15a0ffJN99FXOgHIWVfwe2i
 8I/l/cD7eQqgTVJCSeKhbmBchYQ9N20bHLiTfifw==
X-Received: by 2002:a05:6a21:8281:b0:42e:75b9:94b4 with SMTP id
 adf61e73a8af0-430dd91cc09mr1581713637.59.1797935832949; 
 Tue, 22 Dec 2026 02:37:12 -0800 (PST)
Received: from steven-studio-System-Product-Name.tailb2763c.ts.net
 (2001-b011-7013-36f9-fba4-9cbe-6a44-b2c7.dynamic-ip6.hinet.net.
 [2001:b011:7013:36f9:fba4:9cbe:6a44:b2c7])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-ce41d12a24bsm8280188a12.5.2026.12.22.02.37.11
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 02:37:12 -0800 (PST)
From: steven-studio <stevenyu.supreme@gmail.com>
To: maarten.lankhorst@linux.intel.com, mripard@kernel.org, tzimmermann@suse.de,
 airlied@gmail.com, simona@ffwll.ch
Cc: imre.deak@intel.com, dri-devel@lists.freedesktop.org,
 stevenyu.supreme@gmail.com
Subject: Re: [PATCH] drm/tests: connector: Don't tear down the dynamic
 connector twice
Date: Tue, 22 Dec 2026 18:37:09 +0800
Message-ID: <20261222103709.1643039-1-stevenyu.supreme@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
References: <20261213080032.680640-1-stevenyu.supreme@gmail.com>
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi maintainers,

Gentle ping on this patch. Please let me know if any changes are needed.

Thanks,
Che-Wei
