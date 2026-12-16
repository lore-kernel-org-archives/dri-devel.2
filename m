Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD371606A31F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 08:40:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=furiosa.ai header.i=@furiosa.ai header.a=rsa-sha256 header.s=google header.b=aCvYVKZL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 38D5D112593;
	Wed, 16 Dec 2026 08:40:51 +0000 (UTC)
Received: from mail-dl1-f47.google.com (mail-dl1-f47.google.com [74.125.82.47])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D20F7112586
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 08:40:44 +0000 (UTC)
Received: by mail-dl1-f47.google.com with SMTP id
 a92af1059eb24-1b5d5f0ba39so1813754c88.0
 for <dri-devel@lists.freedesktop.org>; Wed, 16 Dec 2026 00:40:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=furiosa.ai; s=google; t=1797410444; x=1798015244; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
 b=aCvYVKZL9A4YVYGHlkjUV1zUfmA79rG/fDOsoqlU7UxLBo8NAmSMztctiwSbyQPVzg
 pz+BZ1OWlqJQ30hg0MDACeqTb0rBm2hraDGG4ODvwWYSmTNS/iwMqr3MaLw8CgI4ilB8
 Cnby8GkXpJEe7G1r2Mch2n6j1JTs4ayFCztYk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797410444; x=1798015244;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=lybA94saAamnlgjqLZ328+kcZcWT1PlLyJHRqKj8Dks=;
 b=dq6xRt38pslM04ktmdx3hotmFELmGvbVbb2GmL2I5s1GI9wnJiXlOamxFrbS/Ddj1R
 kkDg4q1cwtS1fZxpP28+Mysw/wdOcQ4zFZO8xkIBzpz96veaqky/fnR9/doSZgkTDEfV
 2NxcIMiuvu42EjWe0eX/3SdaMMdEac1Q6XFONBoB/22wv7vRY+zmkZNis9OCxWylnPGW
 wPfe5q7n893bQLAGSHjs1kP44z8fYks0JCcyzmPkhZI5ZSsdJ1UrpOgrYrvG6GFCdaWA
 f0XU3MsY8vA12mJcCokXmdjL4XFYGmd57W2WWr02S25v+wsv1zsg8rUr1SdEd0ZKRrwK
 6H1g==
X-Forwarded-Encrypted: i=1;
 AL+hErE96sZ3WIfX5DNZELXKzUuyQbfkbu5siebbf5trehA/SMUVvcPxw8kXtCnzcMkYBdnGiEMvOXGOZJ4=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFrKJxI9R9AXmDHuwekBjpp5OFyVpIeoUmAH/4lmSjSJ+REzACd
 WcpgPiZqlLUCj2LWhap0JNWzILOgozan9Zvfqkqfsztgqa+LTRVJrUddau7XJKbomTE=
X-Gm-Gg: AZFdTZfK1sVmZumBIaRXi7iIZfkyvPAcr2ImRY49CyKvZFLiAuHkHCWD53UmIAwpAFt
 Zk0dpYxZgNb+cPmTa4Zt0TsFyWqTxvOeVpMXYMaGVQT4+O3Jlii1LPMdrqQry5Avqx+dc4gcEix
 OWIuHYstmrB+IJpPwt40SmGnuPzjLZwuTW7cN04z+eq2nGliF+p0aakcYyTIsI33l6F0NyjQXlv
 AG9B7jlCG5XNT9fCeY7lj6IraF+nYqgZaTEXf2lYKpUdXo43Gj9SO2RFrO8eWU2Gi/o6d/6uCu8
 3HEWDGZOS57V82myItrMrB5yJH0zpLAg46DLL0v+vEIwEWUMy2RL80eHHE/y81nrRxQtdOGyNqe
 YcvJQT/twCM4qG/66rDhHI7z8+3qsf92dJymruqDp/BER/B20Q/YaOEfuLzfu81Ch3ZbY68HCwD
 83mgwdU7ypIrfzx9DCnGTKb0zPnxNgpb2HyOeoKaBZlUA614QDrNhMVpu1Y5zohY00bj7JwElur
 jOx5oVsIS+6HjEVX3pRRe6n0KFJzOkuHAXRhvY1Bq/CPdvn4jWCAzvfm2/rgy45FxJNLp4sxsA4
 w4QPHQ+ZPoR4Q9uT00SVL5Iquza2KVtM8QAX4rXLL3oz/ElVmH2uSO7EtYhPLPTqIWO8sexYBeR
 LxYPiHVx4h6gD0Oe9t7pmbNcuLhMBVkgsQBA=
X-Received: by 2002:a05:7023:d208:10b0:1a0:b8f5:872d with SMTP id
 a92af1059eb24-1b8e706b402mr1574809c88.4.1797410443727; 
 Wed, 16 Dec 2026 00:40:43 -0800 (PST)
Received: from rock-5b-plus ([61.83.209.48]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b78418aec6sm9631163c88.4.2026.12.16.00.40.40
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 00:40:43 -0800 (PST)
From: Sidong Yang <sidong.yang@furiosa.ai>
To: Heiko Stuebner <heiko@sntech.de>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>, Oded Gabbay <ogabbay@kernel.org>,
 Philipp Stanner <phasta@kernel.org>, Danilo Krummrich <dakr@kernel.org>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <ckoenig.leichtzumerken@gmail.com>,
 Tvrtko Ursulin <tursulin@ursulin.net>,
 =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>,
 Gyeyoung Baek <gye976@gmail.com>, dri-devel@lists.freedesktop.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v6 0/2] accel/rocket: Report NPU usage through fdinfo
Date: Wed, 16 Dec 2026 17:39:17 +0900
Message-ID: <20261216084022.1098238-1-sidong.yang@furiosa.ai>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261206042530.571378-1-sidong.yang@furiosa.ai>
References: <20261120141225.789350-1-sidong.yang@furiosa.ai>
 <20261206042530.571378-1-sidong.yang@furiosa.ai>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Heiko,

Both patches are reviewed (Maíra and Gyeyoung, plus Tvrtko and Philipp
for the scheduler side) and still apply to drm-misc-next.

If Tomeu has no objection, could you take them through drm-misc-next?

Thanks,
Sidong
