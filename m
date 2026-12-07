Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F033A606A31D
	for <dri-devel@archiver.kernel.org>; Tue,  8 Dec 2026 15:43:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TOfr4FxW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 30C8F10FBCA;
	Tue,  8 Dec 2026 15:43:42 +0000 (UTC)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com
 [74.125.82.173])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 947F810F163
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 10:19:33 +0000 (UTC)
Received: by mail-dy1-f173.google.com with SMTP id
 5a478bee46e88-33c10faf6easo436893eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 07 Dec 2026 02:19:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796638773; x=1797243573; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
 b=TOfr4FxW4bXrOSMe04xu0FwgAM4/e3cNGFIiHk9VIO1SXntJ61R8ycy5+H7hvpgDsz
 8sit0lMiZRCO6JgGR3tVbNNgCGVQ8AY0ho6Y3YGgkwzShyoQDco5sWFsOFQFv07SrY74
 +CqvI0E+b/NshMr45OH+J3/6rgLq6d47Z1rdXut8hCsGoLgr9JB/JACZ0VIziHZi4DZY
 GuYHL4RA9tZMtt9MBcLt551bbVHsKmRKv7gJvR1M33xpM2+DEqx+eREYhEgMNA2U2WFJ
 S5AellwdNka1XVzqCKl4tQGyyMsQO6v9KsNz2e+uyLItGNfnQObNSYn/fZ1yNwKou4zb
 YGfw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796638773; x=1797243573;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=wA6k6oLb3OBstWE7dIHEpUGrN2+WQ5hF7TRT2NJ20Xk=;
 b=eJb+ixLB8YDEpFF3H4MruRcobsXiCtYT3W2cIK/yyU0NveeODt/FDLlabrnXztqie5
 7lH6EbvM/8Rs40RGM2TAzLdC62KV4M355anO0hicgQn7tMuJgfLWvuqxkxHbSCtpONAv
 veSr2qJrHPm2m+29pBCtkDHkmMrAYaCZkX17pYKEbWZGpVa90Ap2e0USHMHAstBN7f1Q
 jdhRnRaP83UMkMc89Xknj60lGQMZafRkvawRpzZsO1I8r5JcrsWaG5BXIrBtuRwYQGZa
 nNM7e1GhTBmIXFsFoJJbU1LjvHUqjR31xJlmE2hAdOA46j7D+X4me2B5n4Eh/JmC8zv+
 zDIg==
X-Forwarded-Encrypted: i=1;
 AL+hErGAMi6pymNLUjJn4Y8GYbmN6oArI/0w6Vndnq4h3lk92pnUT7lmeQo9KgZr/3lcyhDKe1ulngeyL9E=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z93hKUH5qf77FhPGVNsj9NmK8P11SQQQvpafPwszTx65PMXwR4x
 wBtdK+6gHhmr7WNuqARvFGEfNotuSTxDUFk6ND5oHU1zkrZKFXDBbvlJ
X-Gm-Gg: AZFdTZdrIN0uL2B4nNwIW1GdI8vODlvioVqqIwVK8Ib0sCDb/GGE3scH9YLbLxi8R+m
 TEi8z4oNtr26XOdMZKlbOzkLxh7nDddKynCkWXo/6MNPNi1jyqPGIANJJywXHQTQAj0T9qqYgvA
 oLVdQwxN7+JpNQpzXd4UFDI135/jndSm7qj4Hwigy0P/TfLEHJYmy0EnakE/AQ1J2NQLJCa4sTu
 v0Z31UeDUeAZ91iMTlB2yqpV3bOegykk/BRfBHp5d/o4Opt43IyRCUiB5ge/21zB1UZVx4h/Dun
 geN1G9X4M6AZdr1sWDf8bMnx9miiC6faIVZKpQe2UgCzyZxhRb4tQyIgjnkIx6SiWfcM6H9eiET
 4d0Sr5J20p5WPyxsiLpGwfG3mzWu87eOGDczpN7U4vWgw0CHuJ7KcJPHNPTyKTZVQX7FDPNsMA6
 w4E3XNFEryf7cYu2Ut5TxyWeO5sqNd8nU5s114snFau9Bb/Z2YMXRO8RpoNEnEQhkzYxiKKaSmX
 WPW7tSOA1Yn9m32trOtgWc3rifBNRFITZuon27ULffohPS3A2pkh9Ki42zshevLh4GOnJ0T/GIh
 +hLXPS/foREGOhe6EMUbBbqT6TvlD//wTBkUIQLw/P3UG1YALcxST6ZUCKmUba/BJ6l9cIbCzWQ
 OA3PRql9IHZyUB1KeIggb4JMY/bid7B0czID1IAb1VP/3KFiUBp4+HcDZtpMFuYybgG29rFZVdM
 WRPE/PWCyC9gwMKYVsFv0qK12s+4+3B8E+NbqQIHYdtUAje/E74dAMdOMzsjLca4SHYD84xhZjg
 T82Y50aJT7cbbzUKIittUlr
X-Received: by 2002:a05:7300:4718:b0:36d:5fbc:8c8d with SMTP id
 5a478bee46e88-38760710baamr11040160eec.2.1796638772691; 
 Mon, 07 Dec 2026 02:19:32 -0800 (PST)
Received: from cachyos-aura ([2409:40f3:1440:6287:3548:2f5:38c6:3cfb])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-387521bb842sm39615587eec.15.2026.12.07.02.19.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 07 Dec 2026 02:19:32 -0800 (PST)
From: Navon John Lukose <navonjohnlukose@gmail.com>
To: ukw2d <kromerx@gmail.com>,
 =?UTF-8?q?Tales=20A=2E=20Mendon=C3=A7a?= <talesam@gmail.com>
Cc: Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com,
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 regressions@lists.linux.dev, stable@vger.kernel.org
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
Date: Mon,  7 Dec 2026 15:49:20 +0530
Message-ID: <20261207101920.1266774-1-navonjohnlukose@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
References: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Tue, 08 Dec 2026 15:43:14 +0000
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

Hi Vlad,

That variant is already posted as a follow-up to d5b0bf3f37f1:

https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/

It adds XE_BO_FLAG_FORCE_WC next to NEEDS_UC for the workaround buffers,
so the CPU mapping is write-combined while the GGTT side stays uncached.
On Tales's 7d51 it took resume from 2.43-2.97 s to 0.39-0.40 s, and he
gave it his Reviewed-by and Tested-by. No maintainer has replied yet and
Intel CI has not run on it.

It applies to 7.3.y (I carry it on 7.3.5). If it brings your resume back
to ~0.3 s, a Tested-by on that thread would help.

#regzbot monitor: https://lore.kernel.org/all/20261003222145.67240-1-navonjohnlukose@gmail.com/
#regzbot fix: drm/xe: Map Wa_22016122933 buffers WC on the CPU side

Thanks,
Navon
