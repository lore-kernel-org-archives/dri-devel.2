Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF11F606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:30:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qzgolHl9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D850310FFF1;
	Wed,  2 Dec 2026 09:30:38 +0000 (UTC)
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B4B510FC70
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 07:00:23 +0000 (UTC)
Received: by mail-dl1-f53.google.com with SMTP id
 a92af1059eb24-1b265399b07so874147c88.0
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 23:00:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796194823; x=1796799623; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ruuQl8Ux6hVXqhgV3VV2721AqKd1gr/1eBN+eAfiWm0=;
 b=qzgolHl9qgptTSeGRScx5hUhWhJJ4c8ePgJWMSrOwE/khyqY6Ul/TPHsUK0/8JxrCN
 9pYYTFJvnGsbm6xnAsrbSFzYtoY7TGyL272c7FB6DOLV8Tdp3WQABeK7MkFxy/f3lczq
 wocnXqfe9ELLJVW3FRasgSCy4R2PURviFeGv/f7w0AXa6mPjHi/tRN8/vh1e14H8rQrO
 pqzl5a3luMQ+TPpSrTDGoLK/8qD9NMkNO4LugUXKfWJkc7Vo0YgoTndPJpMKRqGc7iCQ
 ttV+GvkbG28Ch3VeY7BmwnrJpiaQDD4UspSnDovcPZYgcexZ3BD5xlhPZgeG0OFtjD/y
 dbVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796194823; x=1796799623;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=ruuQl8Ux6hVXqhgV3VV2721AqKd1gr/1eBN+eAfiWm0=;
 b=b9FjoOPBXHJ9BTmzzUb2pJXiC43k9TcpII+ABYu/RwtincKJVJTUODcKYNV2UqniYp
 QDZCTcaMP5RixhGMeNVHVjR1GatWR6/D+qvrmrvphNFVwviOLNaJtyeaJOmW8sDgmU65
 h++1Gy4IWUC8gtst3u6gaYVopDs3zLMWX7f10tcM97P61lLpvCQHZv2jOWimTrUJhS9y
 Gb0vXWcTvre3Z1T2gpeMxi8r16SoRlbsrnfaO36RFCgyvcLNymh4AviIKD2DiY3dhP7N
 FMjgFgnDvzccZcFti99zBsSUvKtdE4P4nPkPNEfw5mTsnP7RJixFgQCMv4N30kfD37Ii
 sVzA==
X-Forwarded-Encrypted: i=1;
 AL+hErGyn+m/5OWuRpGzYGGUhd5MsTnTHbc9mi5LxLxRgF8BQk7P6b8qxV4hXV+U8e+q3sRp562S3+ZzfAQ=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8d2Eeh++vUc0VG2rkct19s9V3F8InqfcVtFB1nn/nMtvwOCi1e
 edW8ClzT4i7MiOLDmoKQZ6UnEgZGB21KapYj8R/WTb5a098xGyGTdDCT
X-Gm-Gg: AZFdTZcfsm/ihrH4ZLX4NvzNmTxamGL/cbGuF/8yiWufqAJEFB+QxexgUaHSKJeNtYP
 f1G9k38osXWGu7I66FD5UA22DNRNlP+rY4khT3XXU1ypBEn2h/2ZBD28tvBV51U6K8C7bFYHHa3
 CBgUBLPw86QF0Cqg5u2X7X/Ehx4vYK0dzqpRUUceEjjDh2CuO6lNPyUMtCOhxHvWzv4R/na9Pcg
 AX47YbkREIDlCbhZCHjr14rcLzIS/kdYsIHndmIvhZWXFIDhSOU4g5bdnATqLjPzZ9SERrFilDb
 yO/TpJ1b8c+wbXRkqLdkFywjz0hXsD+apxisJfo0Fa/4DSPi/k+3dGW7u6hwfIurTlP6t7plg0T
 bnXWTKjVzeCc7q0hSUk/yWB7AFcODajFxYkVCg6JjXA5088qSoRoPiBCRgXOQsubNOXiQLpfQoW
 sKe7CEkHCbTEQAYDplOAAkqQkIs8Vk8VWjOA/mKXAGZ4TGVSHaABcO7GoOtKg1Z0BwbWh6c8FNt
 2h7kJeJLle6/m1jNxAEOnL/tepHWVMSxoP2ajAvE/ZHvQUY8mbfQSeuC+AenqcZM5kC9u89nzNC
 0jXNWU42QvoeDwGzNmgw4SdrTKvVZZTEvJqglWJwT6S+15c21oTf71qhVdOOxewiqnFRNov+74l
 geuwFhoDyVxB0kXcb2K8ASQKqDwolb2UGeWATV+VuJzCauJEYU6H/DpzBjf4g/VmiDvQ6d+t+4I
 qCfphm5mGMdOb48OQNOwrKmtbl4xMYOnlPidKcAXCUfI0XAMI9pRnsYD6NcuEMLW4LohBwSnsu
X-Received: by 2002:a05:7022:f516:b0:17f:641e:7f6b with SMTP id
 a92af1059eb24-1b556850c86mr50826146c88.1.1796194822333; 
 Tue, 01 Dec 2026 23:00:22 -0800 (PST)
Received: from cachyos-aura ([106.222.179.191])
 by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b55ff0e4e6sm82669687c88.11.2026.12.01.23.00.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 23:00:21 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: =?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org
Subject: Re: [PATCH] drm/xe: Map Wa_22016122933 buffers WC on the CPU side
Date: Wed,  2 Dec 2026 12:30:14 +0530
Message-ID: <20261202070014.1435189-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261018192639.97118-1-talesam@gmail.com>
References: <20261018192639.97118-1-talesam@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 02 Dec 2026 09:30:25 +0000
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Matt, Daniele, Thomas, Rodrigo,

Ping on this one. It is the CPU-WC variant Tales asked about on 31 Aug
[1], with the GPU side left UC for i915 parity.

d5b0bf3f37f1 ("drm/xe: Implement Wa_22016122933") is in v7.4-rc5 and
shipped in 7.3.4, and on its own it adds about 3 s to xe probe and 2.5 s
to every s2idle resume on ARL-H. This patch has a Fixes: tag for it and
Tales's Reviewed-by and Tested-by above, and it still applies to
drm-xe-fixes.

Two more ARL-H machines have run it, reported on drm/xe#8678 [2]. Probe
dropped from 3.0-4.3 s to 0.5-1.6 s, and neither saw a TLB invalidation
timeout.

Intel CI never ran on it. Patchwork series 175580 stopped at
LGCI.VerificationFailed because my address is not on the CI allowlist.
Could someone trigger a retest?

[1] https://lore.kernel.org/intel-xe/CAHBRX4G2OEk2gDvpbDTt_NDWteSzngmU2E+9hGKFP9h=aBpd4A@mail.gmail.com/
[2] https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/8678

Thanks,
Navon
